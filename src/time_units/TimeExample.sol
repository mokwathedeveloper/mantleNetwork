// SPDX-License-Identifier: MIT
// Concept: Time units (seconds, minutes, hours, days, weeks)
// Description: Solidity provides built-in time unit suffixes.
// Lesson: HackQuest - time

pragma solidity ^0.8.17;

contract TimeExample {
    // 1 == 1 seconds
    // 1 minutes == 60 seconds
    // 1 hours == 3600 seconds
    // 1 days == 86400 seconds
    // 1 weeks == 604800 seconds

    function getPastTimestamp() public view returns (uint256) {
        // Current timestamp minus 30 days.
        return block.timestamp - 30 days;
    }

    function getFutureTimestamp() public view returns (uint256) {
        // Current timestamp plus 1 week.
        return block.timestamp + 1 weeks;
    }
}
