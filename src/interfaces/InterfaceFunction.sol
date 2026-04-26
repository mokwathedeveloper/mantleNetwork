// SPDX-License-Identifier: MIT
// Concept: Functions inside an interface
// Description: All interface functions are implicitly external and have no body.
// Lesson: HackQuest - interface - define (quest 3/3)

pragma solidity ^0.8.17;

interface IToken {
    function transfer(address to, uint256 amount) external;
    function balanceOf(address account) external view returns (uint256);
}
