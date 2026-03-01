const hre = require("hardhat");

async function main() {

  const [deployer] = await hre.ethers.getSigners();

  console.log("Deploying contracts with:", deployer.address);

  const Registry = await hre.ethers.getContractFactory("ALUAssetRegistry");
  const registry = await Registry.deploy();
  await registry.waitForDeployment();

  console.log("Registry deployed to:", await registry.getAddress());

  const logoHash = "0xYOUR_REAL_HASH_HERE";

  const tx = await registry.registerAsset(
    "ALU Logo",
    "png",
    logoHash
  );
  await tx.wait();

  console.log("ALU Logo Registered");

  const Token = await hre.ethers.getContractFactory("ALULogoToken");
  const token = await Token.deploy(deployer.address);
  await token.waitForDeployment();

  console.log("ALU Logo Token deployed to:", await token.getAddress());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
