// SPDX-License-Identifier: MIT
// Concept: Hash calculation with `keccak256`
// Description: keccak256 is the primary hashing function in Solidity.
// Lesson: HackQuest - hash

pragma solidity ^0.8.17;

contract HashExample {
    function computeHash(bytes memory data) public pure returns (bytes32) {
        // Hash the raw bytes input.
        return keccak256(data);
    }

    function computeHashFromString(string memory str) public pure returns (bytes32) {
        // Encode string to bytes first, then hash.
        return keccak256(abi.encodePacked(str));
    }
}
