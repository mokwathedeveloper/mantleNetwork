// SPDX-License-Identifier: MIT
// Concept: `abi.decode` – decodes bytes back into given types.
// Lesson: HackQuest - abi.decode

pragma solidity ^0.8.17;

contract Example {
    function decodeData(bytes memory data) public pure returns (uint256, string memory) {
        // Decode bytes into (uint256, string).
        (uint256 num, string memory text) = abi.decode(data, (uint256, string));
        return (num, text);
    }
}
