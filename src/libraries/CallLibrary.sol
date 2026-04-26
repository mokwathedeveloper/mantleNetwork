// SPDX-License-Identifier: MIT
// Concept: Calling library functions directly
// Lesson: HackQuest - library-call

pragma solidity ^0.8.17;

library DexLibrary {
    function getReward(address account) external view returns (uint) {
        return 0;
    }

    function add(uint a, uint b) internal pure returns (uint) {
        return a + b;
    }
}

contract Example {
    function test(address account) public view returns (uint) {
        // Direct call to library function
        DexLibrary.getReward(account);
        // Another direct call
        return DexLibrary.add(5, 3);
    }
}
