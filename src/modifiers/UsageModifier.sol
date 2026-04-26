// SPDX-License-Identifier: MIT
// Concept: Using a modifier on a function
// Lesson: HackQuest - Function Modifier Usage

pragma solidity ^0.8.17;

contract Person {
    uint public age;

    modifier checkAge(uint _age) {
        require(_age > 18, "Age must be more than 18.");
        _;
    }

    // Apply the modifier to the function.
    function setAge(uint _age) public checkAge(_age) {
        age = _age;
    }
}
