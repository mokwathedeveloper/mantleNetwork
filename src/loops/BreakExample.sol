// SPDX-License-Identifier: MIT
// Concept: `break` in loops
// Description: Exits the loop immediately.
// Lesson: HackQuest - Break

pragma solidity ^0.8.17;

contract BreakExample {
    function testBreak() public pure {
        for (int a = 0; a < 20; a++) {
            if (a == 10) {
                break; // Loop terminates when a reaches 10
            }
            // This code runs for a = 0..9 only
        }
    }
}
