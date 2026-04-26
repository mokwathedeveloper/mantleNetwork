// SPDX-License-Identifier: MIT
// Concept: Defining an interface
// Description: Interfaces contain only function signatures, no implementation or state.
// Lesson: HackQuest - interface - define

pragma solidity ^0.8.17;

interface IToken {
    // Interface functions must be `external`.
    function transfer(address to, uint256 amount) external;
}
