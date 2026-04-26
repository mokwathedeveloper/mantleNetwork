// SPDX-License-Identifier: MIT
// Concept: Initializing parent constructor from child
// Lesson: HackQuest - inheritance - constructor

pragma solidity ^0.8.17;

contract ERC20 {
    string public name;
    string public symbol;

    constructor(string memory _name, string memory _symbol) {
        name = _name;
        symbol = _symbol;
    }
}

// Child calls parent constructor with arguments.
contract MyToken is ERC20 {
    constructor() ERC20("HackQuest", "HQ") {}
}
