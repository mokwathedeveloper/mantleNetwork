// SPDX-License-Identifier: MIT
// Concept: Constants in Solidity
// Description: Constants are compile-time values that cannot change. They save gas.
// Lesson: HackQuest - Constant

pragma solidity ^0.8.17;

contract Variables {
    // Constant variables are typically UPPERCASE.
    // This constant stores the maximum fee allowed.
    uint256 public constant MAXFEE = 10;
}
