// SPDX-License-Identifier: MIT
// Concept: `fallback()` function
// Description: Called when a function that doesn't exist is called, or when
//              Ether is sent with non-empty calldata and no receive() exists.
// Lesson: HackQuest - fallback

pragma solidity ^0.8.17;

contract Example {
    event FallbackCalled(address sender, uint amount, bytes data);

    // fallback() can be payable to also accept Ether.
    fallback() external payable {
        emit FallbackCalled(msg.sender, msg.value, msg.data);
    }
}
