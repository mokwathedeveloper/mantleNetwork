// SPDX-License-Identifier: MIT
// Concept: `receive()` function
// Description: Called automatically when Ether is sent with empty calldata.
// Lesson: HackQuest - Receive

pragma solidity ^0.8.17;

contract Example {
    event Received(address sender, uint amount);

    // receive() must be external payable, no arguments, no return value.
    receive() external payable {
        emit Received(msg.sender, msg.value);
    }

    function getBalance() public view returns (uint) {
        return address(this).balance;
    }
}
