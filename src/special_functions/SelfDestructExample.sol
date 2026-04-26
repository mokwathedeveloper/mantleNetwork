// SPDX-License-Identifier: MIT
// Concept: `selfdestruct` – halts contract and sends remaining Ether to target.
// Warning: Deprecated in newer EVM versions (EIP-6049). Avoid in production.
// Lesson: HackQuest - selfdestruct

pragma solidity ^0.8.17;

contract Example {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    function destroy(address payable target) public {
        require(msg.sender == owner, "Not owner");
        // Self-destruct: sends all remaining Ether to target.
        selfdestruct(target);
    }

    receive() external payable {}
}
