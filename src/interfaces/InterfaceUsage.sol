// SPDX-License-Identifier: MIT
// Concept: Using an interface to call an external contract
// Lesson: HackQuest - interface - usage

pragma solidity ^0.8.17;

interface IERC20 {
    function balanceOf(address account) external view returns (uint256);
}

contract Example {
    function getBalance(address tokenAddress, address user) public view returns (uint256) {
        // Cast tokenAddress to IERC20 interface and call balanceOf.
        return IERC20(tokenAddress).balanceOf(user);
    }
}
