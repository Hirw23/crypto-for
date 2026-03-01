# ALU Asset Registry & Tokenisation

## Project Overview
This project registers the ALU logo as a unique NFT on the Ethereum blockchain and tokenises it into ERC-20 tokens representing fractional ownership.  
- **ALUAssetRegistry (ERC-721):** Registers and protects the unique ALU logo.  
- **ALULogoToken (ERC-20):** Creates 1,000,000 tokens (ALUT) representing ownership shares of the logo.  
The NFT ensures uniqueness and proof of ownership, while the ERC-20 token allows stakeholders to hold fractions of the logo.

## ALU Logo SHA-256 Hash
This hash corresponds to the actual `alu-logo.png` file and can be used to independently verify the logo’s integrity.

## Setup Instructions

### 1. Install Dependencies
Make sure Node.js and npm are installed. Then, in the project directory, run:

```bash
npm install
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

##Deploy contracts locally

npx hardhat run scripts/deploy.js

Run automated tests

npx hardhat test

This deploys ALUAssetRegistry first and registers the logo NFT, then deploys ALULogoToken with the full supply minted to the deployer.

Versions Used

Solidity: 0.8.20

Hardhat: 2.14.0

Development Notes

During development, I encountered these issues:

Duplicate NFT registration: Initially, the contract allowed registering the same logo multiple times. I resolved this by mapping bytes32 contentHash → bool to prevent duplicates.

Token distribution errors: If I tried to transfer more tokens than the owner balance, the contract reverted. I added checks in distributeShares() to ensure the amount is valid and the owner has enough balance.

SHA-256 hash mismatch: Initially, I used a placeholder hash. I resolved this by generating the hash from the actual alu-logo.png file using a Node.js script:
