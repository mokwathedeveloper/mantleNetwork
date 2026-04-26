// SPDX-License-Identifier: MIT
// Concept: Contract inheritance using `is`
// Lesson: HackQuest - inheritance - Contract Inheritance

pragma solidity ^0.8.17;

// Parent contract
contract ERC20 {
    string public name;
    string public symbol;
}

// Child contract inherits all non-private members of ERC20.
contract MyToken is ERC20 {
    // MyToken now has `name` and `symbol` from ERC20.
}
