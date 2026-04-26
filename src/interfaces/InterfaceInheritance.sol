// SPDX-License-Identifier: MIT
// Concept: Contract inheriting an interface
// Description: The contract must implement all functions declared in the interface.
// Lesson: HackQuest - interface - Interface Inheritance

pragma solidity ^0.8.17;

interface IERC20 {
    function transfer(address to, uint256 amount) external;
    function balanceOf(address account) external view returns (uint256);
}

// Contract implements the IERC20 interface.
contract ERC20 is IERC20 {
    mapping(address => uint256) private _balances;

    function transfer(address to, uint256 amount) external override {
        _balances[to] += amount;
    }

    function balanceOf(address account) external view override returns (uint256) {
        return _balances[account];
    }
}
