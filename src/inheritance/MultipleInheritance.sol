// SPDX-License-Identifier: MIT
// Concept: Multiple inheritance
// Description: A contract can inherit from multiple parent contracts.
// Lesson: HackQuest - inheritance - Multiple inheritance

pragma solidity ^0.8.17;

contract Mom {
    function greetMom() public pure returns (string memory) {
        return "Hello from Mom";
    }
}

contract Dad {
    function greetDad() public pure returns (string memory) {
        return "Hello from Dad";
    }
}

// Child inherits from both Mom and Dad.
contract A is Mom, Dad {
    // A has both greetMom() and greetDad()
}
