// SPDX-License-Identifier: MIT
// Concept: Catching specific `require`/`revert` errors
// Lesson: HackQuest - try catch-catch error

pragma solidity ^0.8.17;

contract Example {
    function add(uint num1, uint num2) public pure returns (uint) {
        return num1 + num2;
    }

    function test() public {
        try this.add(2, 3) returns (uint) {
            // success
        } catch Error(string memory err) {
            // handles revert/require with a reason string
        } catch {
            // handles all other errors
        }
    }
}
