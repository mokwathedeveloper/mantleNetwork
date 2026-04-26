// SPDX-License-Identifier: MIT
// Concept: Defining a library
// Description: Libraries are stateless containers of reusable pure/view functions.
// Lesson: HackQuest - library-define

pragma solidity ^0.8.17;

library MathLibrary {
    function add(uint a, uint b) internal pure returns (uint) {
        return a + b;
    }

    function sub(uint a, uint b) internal pure returns (uint) {
        return a - b;
    }
}
