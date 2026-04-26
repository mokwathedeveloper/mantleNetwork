// SPDX-License-Identifier: MIT
// Concept: Sending ETH with a function call using `{value: ...}`
// Lesson: HackQuest - Function payment

pragma solidity ^0.8.17;

contract PaymentExample {
    // Demonstrates passing ETH value when calling a payable function.
    function convert() public payable {
        // Call another payable function and forward 10 wei
        this.receiveValue{value: 10}();
    }

    function receiveValue() external payable {}
}
