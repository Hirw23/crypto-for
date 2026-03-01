// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract ALULogoToken is ERC20, Ownable {
    uint256 public constant TOTAL_SUPPLY = 1_000_000 * 10 ** 18; // 1,000,000 tokens with 18 decimals

    constructor(address logoOwner) ERC20("ALU Logo Token", "ALUT") {
        require(logoOwner != address(0), "Invalid owner address");
        _mint(logoOwner, TOTAL_SUPPLY);
    }

    /**
     * @dev Distribute ownership shares to a recipient
     */
    function distributeShares(address recipient, uint256 amount) external onlyOwner {
        require(amount > 0, "Amount must be greater than zero");
        require(balanceOf(msg.sender) >= amount, "Not enough tokens to distribute");
        _transfer(msg.sender, recipient, amount);
    }

    /**
     * @dev Returns ownership percentage as a whole number
     */
    function ownershipPercentage(address wallet) external view returns (uint256) {
        uint256 balance = balanceOf(wallet);
        return (balance * 100) / TOTAL_SUPPLY;
    }
}
