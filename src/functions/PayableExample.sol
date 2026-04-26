// SPDX-License-Identifier: MIT
// Concept: Function `payable` modifier
// Description: Allows a function to receive Ether.
// Lesson: HackQuest - Function payable

pragma solidity ^0.8.17;

contract PayableExample {
    // A payable function can accept ETH.
    function receivePayment() public payable {
        // msg.value contains the amount of wei sent
    }
}
