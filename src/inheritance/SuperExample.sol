// SPDX-License-Identifier: MIT
// Concept: Calling parent function with `super`
// Lesson: HackQuest - inheritance - super

pragma solidity ^0.8.17;

contract Parent {
    function name() public pure virtual returns (string memory) {
        return "Parent";
    }
}

contract Child is Parent {
    function getName() public pure returns (string memory) {
        // Call parent's name() function via super.
        return super.name();
    }
}
