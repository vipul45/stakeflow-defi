# StakeFlow — DeFi Staking dApp

A modern DeFi staking platform featuring a custom **ERC-20 token** and a secure staking contract with stake, unstake, and reward claiming functionality.

Built with **Solidity**, **Hardhat**, **Next.js**, and **Ethers.js**.

## 🚀 Key Features

- **Custom ERC-20 Token** (`SFT`) with initial supply
- **Time-weighted Rewards** — Earn rewards based on staking duration
- **Stake / Unstake / Claim** — Full user control with reentrancy protection
- **Pausable Contract** — Emergency stop mechanism for safety
- **Transparent Rewards** — On-chain calculation of pending rewards
- **Modern Frontend** — Wallet connection + clean staking dashboard

## 🛠 Tech Stack

**Blockchain**
- Solidity ^0.8.20
- Hardhat
- OpenZeppelin Contracts (ERC20, ReentrancyGuard, Ownable, Pausable)

**Frontend**
- Next.js 14 + TypeScript
- Ethers.js v6
- Tailwind CSS
- Wallet connection (MetaMask + others)

## 📁 Project Structure

```
stakeflow-defi/
├── contracts/
│   └── StakeFlow.sol
├── scripts/
├── test/
├── frontend/          # Next.js dApp (recommended)
└── README.md
```

## ⚡ Getting Started

```bash
npm install
npm run compile
npm test
```

### Deploy

Add your `.env` with Sepolia RPC and private key, then run the deploy script.

## 🖥 Frontend Recommendations

Create a Next.js app and integrate:
- Wallet connection
- Stake form
- Dashboard showing staked amount + pending rewards
- Transaction history

This project demonstrates strong **DeFi**, **token development (ERC-20)**, and **smart contract security** skills.

## 👨‍💻 Author

**Vipul Kumar Jha**
[GitHub](https://github.com/vipul45) | [LinkedIn](https://linkedin.com/in/vipul-kumar-jha)

---

*Part of portfolio for Full Stack Blockchain Developer roles.*