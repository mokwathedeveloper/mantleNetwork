// SPDX-License-Identifier: MIT
// Concept: Multiple modifiers on a single function
// Description: Modifiers are applied in order from left to right.
// Lesson: HackQuest - Function Modifier multiple modifier

pragma solidity ^0.8.17;

contract Example {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    modifier checkBalance(uint amount) {
        require(amount > 0, "Balance insufficient");
        _;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    function transfer(address recipient, uint amount)
        public
        checkBalance(amount)
        onlyOwner
    {
        // transfer logic
    }
}
