// SPDX-License-Identifier: MIT
// Concept: Flash loan vulnerability – arbitrary external call after token transfer.
// Description: The lender calls an arbitrary target with arbitrary data before
//              verifying repayment, enabling reentrancy and fund theft.
// Lesson: HackQuest - Flash Loan Attacks

pragma solidity ^0.8.18;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract MyToken is ERC20 {
    constructor() ERC20("MyToken", "MTK") {
        _mint(msg.sender, 10000 * 10 ** decimals());
    }
}

/// @notice VULNERABLE: arbitrary call before repayment check allows exploitation.
contract LenderPool {
    MyToken public token;

    constructor(MyToken _token) {
        token = _token;
    }

    function flashLoan(
        uint256 amount,
        address borrower,
        address target,
        bytes calldata data
    ) external returns (bool) {
        uint256 balanceBefore = token.balanceOf(address(this));

        token.transfer(borrower, amount);

        // VULNERABILITY: arbitrary external call before repayment check.
        (bool success, ) = target.call(data);
        require(success, "call failed");

        // Repayment check — can be bypassed via the arbitrary call above.
        if (token.balanceOf(address(this)) < balanceBefore) revert("Repay failed");
        return true;
    }
}
