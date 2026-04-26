// SPDX-License-Identifier: MIT
// Concept: Capturing return values in try-catch
// Lesson: HackQuest - try catch-return

pragma solidity ^0.8.17;

contract Example {
    function add(uint num1, uint num2) public pure returns (uint sum) {
        return num1 + num2;
    }

    function test(uint a, uint b) public {
        try this.add(a, b) returns (uint sum) {
            // use sum on success
        } catch {
            // handle failure
        }
    }
}
