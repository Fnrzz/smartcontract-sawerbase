# SawerBase Smart Contract

This repository contains the Solidity source code and Hardhat configuration for **SawerBase**, a decentralized donation platform (dApp) built on the **Base Blockchain**.

This smart contract handles the core donation logic, enabling the routing of crypto assets (specifically IDRX and other ERC-20 tokens) directly from donors to creators' wallets in a *non-custodial* and *gas-optimized* manner.

🔗 **Frontend Repository:** [Fnrzz/sawerbase](https://github.com/Fnrzz/sawerbase)

## ⚡ Key Features

- **Direct Settlement:** Donations are forwarded instantly to the creator's wallet without being held by the platform contract.
- **ERC-20 Support:** Designed to support stablecoins (focusing on IDRX) and other ERC-20 tokens.
- **Event Emission:** Emits real-time on-chain events that are listened to by the frontend to trigger OBS stream overlays.
- **Optimized for Base:** Deployed on the Base Network (L2) for minimal gas fees and lightning-fast transactions.

## 🛠 Tech Stack

- **Solidity:** Smart contract programming language.
- **Hardhat:** Ethereum development environment for compiling, testing, and deploying.
- **Ethers.js:** Library for interacting with the blockchain.
- **Hardhat Ignition:** Declarative deployment system for Hardhat.

## 🚀 Getting Started

Follow these steps to set up and run the project locally.

### Prerequisites

Ensure you have the following installed:
- [Node.js](https://nodejs.org/) (v18 or later)
- npm or yarn

### Installation

1. **Clone the repository:**
```bash
git clone [https://github.com/Fnrzz/smartcontract-sawerbase.git](https://github.com/Fnrzz/smartcontract-sawerbase.git)

cd smartcontract-sawerbase
```

2. **Install dependencies:**

```bash
npm install

```

### Environment Configuration

Create a `.env` file in the root directory. You can use the following template:

```env
# Deployer Wallet Private Key (DO NOT SHARE THIS KEY)
PRIVATE_KEY=your_wallet_private_key_here

# RPC URLs (Base Sepolia Testnet & Mainnet)
BASE_SEPOLIA_RPC_URL=[https://sepolia.base.org](https://sepolia.base.org)
BASE_MAINNET_RPC_URL=[https://mainnet.base.org](https://mainnet.base.org)

# API Key for contract verification (e.g., BaseScan)
ETHERSCAN_API_KEY=your_basescan_api_key

```

### Compilation & Testing

1. **Compile Smart Contracts:**
Ensure there are no Solidity errors.
```bash
npx hardhat compile

```


2. **Run Tests:**
Execute unit tests to ensure the contract logic works as expected.
```bash
npx hardhat test

```



## 📦 Deployment

This project uses **Hardhat Ignition** for deployment.

### Deploy to Local Network (Hardhat Node)

```bash
npx hardhat node
# In a new terminal window:
npx hardhat ignition deploy ./ignition/modules/SawerBase.js --network localhost

```

*(Note: Adjust the module name `SawerBase.js` to match the actual file in your `ignition/modules` folder)*

### Deploy to Base Sepolia (Testnet)

Ensure your deployer wallet has Sepolia ETH for gas fees.

```bash
npx hardhat ignition deploy ./ignition/modules/SawerBase.js --network baseSepolia

```

### Deploy to Base Mainnet

```bash
npx hardhat ignition deploy ./ignition/modules/SawerBase.js --network baseMainnet

```

## 🔍 Contract Verification

After deployment, verify the source code on the block explorer (BaseScan) for transparency.

```bash
npx hardhat verify --network baseSepolia <DEPLOYED_CONTRACT_ADDRESS> <CONSTRUCTOR_ARGS>

```

## 📂 Project Structure

```
smartcontract-sawerbase/
├── contracts/          # Solidity source code (.sol)
├── ignition/           # Hardhat Ignition deployment modules
├── test/               # Testing scripts (Chai/Mocha)
├── hardhat.config.js   # Hardhat configuration
└── package.json        # Project dependencies

```

## 🤝 Contribution

Contributions are welcome! Please feel free to submit an *Issue* for bugs or a *Pull Request* for improvements.

## 📄 License

This project is distributed under the MIT License. See the `LICENSE` file for more details.

