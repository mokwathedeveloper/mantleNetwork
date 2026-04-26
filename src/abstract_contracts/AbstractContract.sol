// SPDX-License-Identifier: MIT
// Concept: Abstract contracts (cannot be deployed directly)
// Description: Abstract contracts can have both implemented and unimplemented functions.
// Lesson: HackQuest - abstract contract

pragma solidity ^0.8.17;

// Abstract contract uses the `abstract` keyword.
abstract contract BaseDao {
    // Unimplemented function — child must implement.
    function vote(uint proposalId) public virtual;

    // Implemented function — shared by all children.
    function getVersion() public pure returns (string memory) {
        return "1.0.0";
    }
}

contract Dao is BaseDao {
    function vote(uint proposalId) public override {
        // implementation
    }
}
