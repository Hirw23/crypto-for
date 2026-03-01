# Sample Hardhat 3 Beta Project (minimal)

This project has a minimal setup of Hardhat 3 Beta, without any plugins.

## What's included?

The project includes native support for TypeScript, Hardhat scripts, tasks, and support for Solidity compilation and tests.

# ALU Asset Registry & Tokenisation

This project registers the ALU logo as an NFT and tokenises it into ERC-20 shares.

## Project Contents

- `contracts/ALUAssetRegistry.sol` – ERC-721 NFT contract for registering the ALU logo  
- `contracts/ALULogoToken.sol` – ERC-20 token contract for logo ownership shares  
- `scripts/deploy.js` – Deploys both contracts and registers the logo  
- `test/ALUAssetRegistry.test.js` – Eight automated tests (NFT + token)  
- `alu-logo.png` – Logo file used to generate SHA-256 hash  
- `hardhat.config.js` – Hardhat configuration file  
- `Project_Report.pdf` – Written report  

## Setup Instructions

1. **Install dependencies**

```bash
npm install

npx hardhat compile

Deploy contracts locally

npx hardhat run scripts/deploy.js

Run automated tests

npx hardhat test
