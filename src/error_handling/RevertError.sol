// SPDX-License-Identifier: MIT
// Concept: Using `revert` with a custom error
// Lesson: HackQuest - revert error

pragma solidity ^0.8.17;

error MyCustomError(string message);

contract Example {
    function process(uint256 value) public pure {
        if (value > 100) {
            // Revert with custom error and message.
            revert MyCustomError("Value exceeds limit");
        }
    }
}
