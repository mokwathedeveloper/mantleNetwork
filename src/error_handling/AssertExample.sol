// SPDX-License-Identifier: MIT
// Concept: `assert` statement
// Description: Checks invariants; consumes all remaining gas on failure.
// Lesson: HackQuest - assert

pragma solidity ^0.8.17;

contract Example {
    function check(uint amount, uint balance) public pure {
        // Assert that amount is <= balance (invariant check).
        assert(amount <= balance);
    }
}
