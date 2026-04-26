// SPDX-License-Identifier: MIT
// Concept: `abi.encodeWithSignature` – encodes a function call using a signature string.
// Lesson: HackQuest - abi.encodeWithSignature

pragma solidity ^0.8.17;

contract Example {
    function encodeTransfer(address to, uint256 amount) public pure returns (bytes memory) {
        // Encodes selector + arguments using the function signature string.
        return abi.encodeWithSignature("transfer(address,uint256)", to, amount);
    }
}
