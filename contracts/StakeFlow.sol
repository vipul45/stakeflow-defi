// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/Pausable.sol";

/**
 * @title StakeFlow
 * @dev Simple ERC-20 staking contract with time-weighted rewards
 */
contract StakeFlow is ERC20, ReentrancyGuard, Ownable, Pausable {
    struct Stake {
        uint256 amount;
        uint256 startTime;
        uint256 lastClaimTime;
    }

    uint256 public constant REWARD_RATE = 100; // 10% APY (simplified)
    uint256 public constant SECONDS_PER_YEAR = 365 days;

    mapping(address => Stake) public stakes;
    uint256 public totalStaked;

    event Staked(address indexed user, uint256 amount);
    event Unstaked(address indexed user, uint256 amount);
    event RewardsClaimed(address indexed user, uint256 amount);

    constructor() ERC20("StakeFlow Token", "SFT") Ownable(msg.sender) {
        _mint(msg.sender, 1_000_000 * 10**decimals()); // Initial supply
    }

    function stake(uint256 _amount) external nonReentrant whenNotPaused {
        require(_amount > 0, "Amount must be greater than 0");
        require(balanceOf(msg.sender) >= _amount, "Insufficient balance");

        _transfer(msg.sender, address(this), _amount);

        Stake storage userStake = stakes[msg.sender];
        
        if (userStake.amount > 0) {
            _claimRewards(msg.sender);
        }

        userStake.amount += _amount;
        userStake.startTime = block.timestamp;
        userStake.lastClaimTime = block.timestamp;

        totalStaked += _amount;

        emit Staked(msg.sender, _amount);
    }

    function unstake(uint256 _amount) external nonReentrant {
        Stake storage userStake = stakes[msg.sender];
        require(userStake.amount >= _amount && _amount > 0, "Invalid unstake amount");

        _claimRewards(msg.sender);

        userStake.amount -= _amount;
        totalStaked -= _amount;

        _transfer(address(this), msg.sender, _amount);

        if (userStake.amount == 0) {
            delete stakes[msg.sender];
        } else {
            userStake.lastClaimTime = block.timestamp;
        }

        emit Unstaked(msg.sender, _amount);
    }

    function claimRewards() external nonReentrant {
        _claimRewards(msg.sender);
    }

    function _claimRewards(address _user) internal {
        uint256 reward = calculateRewards(_user);
        if (reward > 0) {
            stakes[_user].lastClaimTime = block.timestamp;
            _mint(_user, reward);
            emit RewardsClaimed(_user, reward);
        }
    }

    function calculateRewards(address _user) public view returns (uint256) {
        Stake memory userStake = stakes[_user];
        if (userStake.amount == 0) return 0;

        uint256 stakingDuration = block.timestamp - userStake.lastClaimTime;
        uint256 reward = (userStake.amount * REWARD_RATE * stakingDuration) / (SECONDS_PER_YEAR * 1000);
        
        return reward;
    }

    function getStakeInfo(address _user) external view returns (
        uint256 stakedAmount,
        uint256 pendingRewards,
        uint256 stakingSince
    ) {
        Stake memory userStake = stakes[_user];
        return (
            userStake.amount,
            calculateRewards(_user),
            userStake.startTime
        );
    }

    function pause() external onlyOwner {
        _pause();
    }

    function unpause() external onlyOwner {
        _unpause();
    }
}