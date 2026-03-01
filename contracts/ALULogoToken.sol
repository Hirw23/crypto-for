// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract ALULogoToken is ERC20, Ownable {

    uint256 public constant TOTAL_SUPPLY = 1_000_000 * 10 ** 18;

    constructor(address initialOwner)
        ERC20("ALU Logo Token", "ALUT")
        Ownable(initialOwner)
    {
        _mint(initialOwner, TOTAL_SUPPLY);
    }

    function distributeShares(address recipient, uint256 amount)
        public
        onlyOwner
    {
        require(amount > 0, "Amount must be greater than zero.");
        _transfer(owner(), recipient, amount);
    }

    function ownershipPercentage(address account)
        public
        view
        returns (uint256)
    {
        uint256 balance = balanceOf(account);
        return (balance * 100) / TOTAL_SUPPLY;
    }
}
