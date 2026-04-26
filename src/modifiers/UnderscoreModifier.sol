// SPDX-License-Identifier: MIT
// Concept: The `_` placeholder in modifiers
// Description: `_` represents where the modified function body executes.
// Lesson: HackQuest - Function Modifier _

pragma solidity ^0.8.17;

contract Example {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only the owner can call this function.");
        _; // function body executes here
    }
}
