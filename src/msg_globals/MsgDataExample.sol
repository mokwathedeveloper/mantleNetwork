// SPDX-License-Identifier: MIT
// Concept: `msg.data` – raw calldata bytes of the current function call.
// Description: Contains the function selector (4 bytes) + ABI-encoded arguments.
// Lesson: HackQuest - msg.data

pragma solidity ^0.8.17;

contract MsgDataExample {
    function getRawData() public pure returns (bytes memory) {
        // msg.data holds the full calldata including selector + args.
        return msg.data;
    }
}
