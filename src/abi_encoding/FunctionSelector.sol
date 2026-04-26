// SPDX-License-Identifier: MIT
// Concept: Function selector – first 4 bytes of keccak256(signature)
// Lesson: HackQuest - Function Selector

pragma solidity ^0.8.17;

contract Example {
    function thisIsMyFunction(bytes memory a, uint256 b) public pure returns (bytes memory, uint256) {
        return (a, b);
    }

    function getSelector() public pure returns (bytes4) {
        // Derive selector by hashing the canonical signature and taking first 4 bytes.
        return bytes4(keccak256("thisIsMyFunction(bytes,uint256)"));
    }
}
