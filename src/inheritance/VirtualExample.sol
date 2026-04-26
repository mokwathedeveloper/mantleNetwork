// SPDX-License-Identifier: MIT
// Concept: `virtual` keyword allows child contracts to override a function.
// Lesson: HackQuest - inheritance - virtual

pragma solidity ^0.8.17;

contract Base {
    // Mark a function as `virtual` so children can override it.
    function doSome() public virtual {}
}
