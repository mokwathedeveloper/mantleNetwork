// SPDX-License-Identifier: MIT
// Concept: Overriding a parent function with `override`
// Lesson: HackQuest - inheritance - override

pragma solidity ^0.8.17;

contract Parent {
    function dosome() public virtual {}
}

contract Child is Parent {
    // Override the virtual function from Parent.
    function dosome() public override {}
}
