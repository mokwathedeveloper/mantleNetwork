// SPDX-License-Identifier: MIT
// Concept: Missing access control vulnerability.
// Description: changeOwner() is public with no restriction — anyone can take ownership.
// Fix: Add `require(msg.sender == owner)` or use OpenZeppelin Ownable.
// Lesson: HackQuest - Security - Access Control

pragma solidity ^0.8.18;

/// @notice VULNERABLE: no access control on changeOwner.
contract OwnerGame {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    // Anyone can call this and become the owner.
    function changeOwner(address _new) public {
        owner = _new;
    }
}
