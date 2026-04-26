// SPDX-License-Identifier: MIT
// Concept: `abi.encodeWithSelector` – encodes a function call using a bytes4 selector.
// Lesson: HackQuest - abi.encodeWithSelector

pragma solidity ^0.8.17;

contract Example {
    function encodeTransfer(address to, uint256 amount) public pure returns (bytes memory) {
        bytes4 selector = bytes4(keccak256("transfer(address,uint256)"));
        // Encodes selector + arguments using the precomputed selector.
        return abi.encodeWithSelector(selector, to, amount);
    }
}
