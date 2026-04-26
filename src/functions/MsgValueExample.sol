// SPDX-License-Identifier: MIT
// Concept: `msg.value` global variable
// Description: Amount of Wei sent with the transaction (inside payable function).
// Lesson: HackQuest - msg.value

pragma solidity ^0.8.17;

contract DonationContract {
    function receiveDonation() public payable {
        // Local variable storing the sent wei amount.
        uint donations = msg.value;
    }
}
