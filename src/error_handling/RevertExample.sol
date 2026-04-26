// SPDX-License-Identifier: MIT
// Concept: `revert` statement
// Description: Terminates execution and reverts all state changes.
// Lesson: HackQuest - revert

pragma solidity ^0.8.17;

contract Example {
    function terminate() public pure {
        revert("Error message"); // reverts with a reason string
    }
}
