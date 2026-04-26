// SPDX-License-Identifier: MIT
// Concept: Function signature – canonical form: "functionName(type1,type2,...)"
// Lesson: HackQuest - Function Signature

pragma solidity ^0.8.17;

contract Example {
    function mySignature(uint256 a, bool b) public pure returns (uint256) {
        return a;
    }
    // The function signature string is: "mySignature(uint256,bool)"
    // Used as input to keccak256 to derive the function selector.
}
