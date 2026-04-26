// SPDX-License-Identifier: MIT
// Concept: `continue` in loops
// Description: Skips the rest of the current iteration and proceeds to the next.
// Lesson: HackQuest - Continue

pragma solidity ^0.8.17;

contract ContinueExample {
    function testContinue() public pure {
        for (int a = 0; a < 20; a++) {
            if (a == 10) {
                continue; // Skip when a == 10, continue to a == 11
            }
            // This code executes for all a except 10
        }
    }
}
