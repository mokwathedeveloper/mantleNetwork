// SPDX-License-Identifier: MIT
// Concept: ERC20 token using OpenZeppelin
// Lesson: HackQuest - ERC20 Project

pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract MyToken is ERC20, Ownable {
    constructor() ERC20("MyToken", "MTK") Ownable(msg.sender) {
        // Mint 10,000 tokens to deployer on construction.
        _mint(msg.sender, 10000 * 10 ** decimals());
    }

    /// @notice Only the owner can mint additional tokens.
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }
}
