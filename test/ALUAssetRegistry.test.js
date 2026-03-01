const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("ALUAssetRegistry + ALULogoToken", function () {
  let registry, logoToken;
  let owner, addr1, addr2;

  // Sample SHA-256 hash for testing (replace with real one if desired)
  const logoHash = ethers.utils.formatBytes32String("logoHashExample");
  const wrongHash = ethers.utils.formatBytes32String("wrongHash");

  beforeEach(async function () {
    [owner, addr1, addr2] = await ethers.getSigners();

    // Deploy NFT contract
    const Registry = await ethers.getContractFactory("ALUAssetRegistry");
    registry = await Registry.deploy();
    await registry.deployed();

    // Deploy ERC-20 token contract, full supply to owner
    const ALULogoToken = await ethers.getContractFactory("ALULogoToken");
    logoToken = await ALULogoToken.deploy(owner.address);
    await logoToken.deployed();
  });

  // =========================
  // Part B: NFT Tests
  // =========================

  it("should register ALU logo successfully and return token ID", async function () {
    const tx = await registry.registerAsset("ALU Logo", "png", logoHash);
    const receipt = await tx.wait();
    const tokenId = receipt.events[0].args.tokenId;
    expect(tokenId).to.equal(1);
  });

  it("should reject duplicate registration", async function () {
    await registry.registerAsset("ALU Logo", "png", logoHash);
    await expect(
      registry.registerAsset("ALU Logo", "png", logoHash)
    ).to.be.revertedWith("Asset with this hash already registered");
  });

  it("verifyLogoIntegrity returns true for correct hash", async function () {
    await registry.registerAsset("ALU Logo", "png", logoHash);
    const [isValid, msg] = await registry.verifyLogoIntegrity(1, logoHash);
    expect(isValid).to.equal(true);
    expect(msg).to.equal("Logo is authentic.");
  });

  it("verifyLogoIntegrity returns false for incorrect hash", async function () {
    await registry.registerAsset("ALU Logo", "png", logoHash);
    const [isValid, msg] = await registry.verifyLogoIntegrity(1, wrongHash);
    expect(isValid).to.equal(false);
    expect(msg).to.equal("Warning: logo does not match.");
  });

  it("getAsset returns correct metadata", async function () {
    await registry.registerAsset("ALU Logo", "png", logoHash);
    const asset = await registry.getAsset(1);
    expect(asset.assetName).to.equal("ALU Logo");
    expect(asset.fileType).to.equal("png");
    expect(asset.registrant).to.equal(owner.address);
  });

  // =========================
  // Part C: ERC-20 Token Tests
  // =========================

  it("should mint full supply of 1,000,000 ALUT tokens to logo owner on deployment", async function () {
    const totalSupply = await logoToken.totalSupply();
    const ownerBalance = await logoToken.balanceOf(owner.address);
    expect(ownerBalance).to.equal(totalSupply);
    expect(totalSupply).to.equal(ethers.utils.parseUnits("1000000", 18));
  });

  it("distributeShares transfers tokens correctly to a recipient", async function () {
    const amount = ethers.utils.parseUnits("100000", 18);
    await logoToken.distributeShares(addr1.address, amount);
    const addr1Balance = await logoToken.balanceOf(addr1.address);
    expect(addr1Balance).to.equal(amount);
  });

  it("ownershipPercentage returns correct percentage for a wallet", async function () {
    const amount = ethers.utils.parseUnits("100000", 18); // 100,000 tokens
    await logoToken.distributeShares(addr1.address, amount);

    const percentage = await logoToken.ownershipPercentage(addr1.address);
    expect(percentage).to.equal(10); // 100,000 / 1,000,000 = 10%
  });

  it("distributeShares fails if amount is zero", async function () {
    await expect(
      logoToken.distributeShares(addr1.address, 0)
    ).to.be.revertedWith("Amount must be greater than zero");
  });

  it("distributeShares fails if not enough tokens", async function () {
    const hugeAmount = ethers.utils.parseUnits("2000000", 18); // 2M tokens
    await expect(
      logoToken.distributeShares(addr1.address, hugeAmount)
    ).to.be.revertedWith("Not enough tokens to distribute");
  });
});
