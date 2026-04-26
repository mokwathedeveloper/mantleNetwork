// SPDX-License-Identifier: MIT
// Concept: Immutable variables
// Description: Immutables can be set once, either at declaration or in the constructor.
// Lesson: HackQuest - Immutable

pragma solidity ^0.8.17;

contract ImmutableExample {
    // Immutable variable can be set in the constructor.
    // It cannot be changed afterward.
    uint public immutable MAXFEE;

    constructor(uint _maxFee) {
        MAXFEE = _maxFee;
    }
}
