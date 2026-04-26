// SPDX-License-Identifier: MIT
// Concept: Attaching library functions to a type using `using ... for ...`
// Lesson: HackQuest - library-usage

pragma solidity ^0.8.17;

library SafeMath {
    function add(uint256 a, uint256 b) internal pure returns (uint256) {
        return a + b;
    }
}

contract Example {
    // Attach SafeMath functions to the uint256 type.
    using SafeMath for uint256;

    uint256 num = 10;

    function calculate() public view returns (uint256) {
        // num now has .add() as a method.
        return num.add(5);
    }
}
