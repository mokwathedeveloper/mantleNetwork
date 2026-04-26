// SPDX-License-Identifier: MIT
// Concept: `abi.encode` – encodes parameters into ABI-compliant bytes.
// Lesson: HackQuest - abi.encode

pragma solidity ^0.8.17;

contract Example {
    function encodeData(string memory name, uint grade) public pure returns (bytes memory) {
        // Encode name and grade into bytes (padded to 32-byte slots).
        return abi.encode(name, grade);
    }
}
