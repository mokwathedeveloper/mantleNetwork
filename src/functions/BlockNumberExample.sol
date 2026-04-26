// SPDX-License-Identifier: MIT
// Concept: `block.number` global variable
// Description: Current block number.
// Lesson: HackQuest - block.number

pragma solidity ^0.8.17;

contract BlockNumberContract {
    function getCurrentBlock() public view returns (uint) {
        uint currentBlock = block.number;
        return currentBlock;
    }
}
