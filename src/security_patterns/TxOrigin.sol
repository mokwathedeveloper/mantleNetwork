// SPDX-License-Identifier: MIT
// Concept: tx.origin phishing attack.
// Description: tx.origin is always the EOA that initiated the transaction.
//              An attacker contract can trick the owner into calling it,
//              then forward the call to Wallet — tx.origin still equals owner.
// Fix: Use msg.sender instead of tx.origin for authorization.
// Lesson: HackQuest - Security - tx.origin

pragma solidity ^0.8.20;

/// @notice VULNERABLE: uses tx.origin for authorization.
contract Wallet {
    address public owner;

    constructor() payable {
        owner = msg.sender;
    }

    function transfer(address payable _to, uint _amount) public {
        // VULNERABILITY: tx.origin can be spoofed via intermediary contract.
        require(tx.origin == owner, "Not owner");
        (bool sent, ) = _to.call{value: _amount}("");
        require(sent, "Failed to send Ether");
    }
}
