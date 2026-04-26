// SPDX-License-Identifier: MIT
// Concept: Defining an event
// Description: Events log contract activity for off-chain monitoring.
// Lesson: HackQuest - Event define

pragma solidity ^0.8.17;

contract EventContract {
    // Event declaration with a uint parameter.
    event LogData(uint value);
}
