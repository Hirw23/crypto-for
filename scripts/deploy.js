const { ethers } = require("hardhat");

async function main() {
  const [deployer] = await ethers.getSigners();
  console.log("Deploying contracts with account:", deployer.address);

  // 1️⃣ Deploy ALUAssetRegistry
  const ALUAssetRegistry = await ethers.getContractFactory("ALUAssetRegistry");
  const registry = await ALUAssetRegistry.deploy();
  await registry.deployed();
  console.log("ALUAssetRegistry deployed to:", registry.address);

  // Replace with actual SHA-256 hash of the ALU logo
  const logoHash = "0xYOUR_SHA256_HASH_HERE";

  const tx1 = await registry.registerAsset("ALU Logo", "png", logoHash);
  await tx1.wait();
  console.log("ALU Logo registered successfully as NFT");

  // 2️⃣ Deploy ALULogoToken
  const ALULogoToken = await ethers.getContractFactory("ALULogoToken");
  const logoToken = await ALULogoToken.deploy(deployer.address); // Full supply to deployer
  await logoToken.deployed();
  console.log("ALULogoToken deployed to:", logoToken.address);

  const totalSupply = await logoToken.totalSupply();
  console.log("Total ALUT supply minted to deployer:", ethers.utils.formatUnits(totalSupply, 18));
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });
