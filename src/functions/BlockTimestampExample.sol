// SPDX-License-Identifier: MIT
// Concept: `block.timestamp` global variable
// Description: Current block timestamp (seconds since Unix epoch).
// Lesson: HackQuest - block.timestamp

pragma solidity ^0.8.17;

contract BlockTimestampContract {
    function getCurrentTimestamp() public view returns (uint) {
        uint currentTimestamp = block.timestamp;
        return currentTimestamp;
    }
}
