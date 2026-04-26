// SPDX-License-Identifier: MIT
// Concept: `try` / `catch` for external calls
// Description: Handles failures of external contract calls gracefully.
// Lesson: HackQuest - try catch

pragma solidity ^0.8.17;

interface IToken {
    function transfer(address to, uint amount) external returns (bool);
}

contract Example {
    function handleTransfer(IToken token, address to, uint amount) public {
        try token.transfer(to, amount) {
            // success path
        } catch {
            // failure path
        }
    }
}
