// SPDX-License-Identifier: MIT
// Concept: Integer division rounding errors (division before multiplication).
// Description: Solidity truncates integer division. Dividing first loses precision.
//              Always multiply before dividing to preserve precision.
// Lesson: HackQuest - Security - Rounding Errors

pragma solidity ^0.8.20;

contract Exchange {
    uint256 private constant CONVERSION = 1e12;

    /// @notice VULNERABLE: division before multiplication rounds small amounts to 0.
    function swapDAIForUSDC(uint256 usdcAmount) external pure returns (uint256) {
        uint256 daiToTake = usdcAmount / CONVERSION; // loses precision
        return daiToTake;
    }

    /// @notice SAFE: multiply first, then divide to preserve precision.
    function safeSwap(uint256 usdcAmount, uint256 rate) external pure returns (uint256) {
        return (usdcAmount * 1e18) / rate;
    }
}
