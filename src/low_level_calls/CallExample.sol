// SPDX-License-Identifier: MIT
// Concept: Low-level `.call()` for external contract interactions.
// Description: Returns (bool success, bytes returnData). Does not revert on failure.
// Lesson: HackQuest - low level call - call

pragma solidity ^0.8.17;

contract Example {
    function callTransfer(
        address targetAddress,
        address to,
        uint256 amount
    ) public returns (bool, bytes memory) {
        // Encode the function call payload.
        bytes memory data = abi.encodeWithSignature("transfer(address,uint256)", to, amount);
        // Perform low-level call; check success manually.
        (bool success, bytes memory returnData) = targetAddress.call(data);
        return (success, returnData);
    }
}
