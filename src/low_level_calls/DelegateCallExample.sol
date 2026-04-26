// SPDX-License-Identifier: MIT
// Concept: Low-level `.delegatecall()` – executes target code in caller's storage context.
// Warning: Storage layout of caller and target must match to avoid corruption.
// Lesson: HackQuest - low level call - delegatecall

pragma solidity ^0.8.17;

contract DelegateCallExample {
    uint public value; // storage slot 0

    function delegateCallExample(address targetAddress) public {
        bytes memory data = abi.encodeWithSignature("dosome(uint256)", 5);
        // Executes target's code but reads/writes THIS contract's storage.
        (bool success, ) = address(targetAddress).delegatecall(data);
        require(success, "delegatecall failed");
    }
}
