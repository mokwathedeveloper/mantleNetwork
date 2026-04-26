// SPDX-License-Identifier: MIT
// Concept: Indexed event parameters
// Description: `indexed` makes a parameter searchable for off-chain filters.
// Lesson: HackQuest - Event indexed

pragma solidity ^0.8.17;

contract EmitEventContract {
    // Indexed parameter allows efficient filtering by id.
    event LogData(uint indexed id);
}
