// SPDX-License-Identifier: MIT
// Concept: Catching low-level errors (e.g., `assert` / panic failures)
// Lesson: HackQuest - try catch-catch (bytes)

pragma solidity ^0.8.17;

contract Example {
    function someExternalCall() public pure {}

    function test() public {
        try this.someExternalCall() {
            // success
        } catch (bytes memory lowLevelData) {
            // handles low-level exceptions such as panic errors
        }
    }
}
