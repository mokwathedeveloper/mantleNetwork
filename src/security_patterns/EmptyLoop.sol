// SPDX-License-Identifier: MIT
// Concept: Empty array / loop bypass vulnerability.
// Description: If the caller passes an empty `sigs` array, the loop never runs,
//              all signature checks are skipped, and 1 ether is still transferred.
// Fix: Require sigs.length > 0 before the loop.
// Lesson: HackQuest - Security - Empty Loop

pragma solidity ^0.8.20;

contract SimpleBank {
    struct Signature {
        bytes32 hash;
        uint8 v;
        bytes32 r;
        bytes32 s;
    }

    function verifySignatures(Signature calldata sig) public view {
        require(
            msg.sender == ecrecover(sig.hash, sig.v, sig.r, sig.s),
            "Invalid signature"
        );
    }

    /// @notice VULNERABLE: empty sigs array bypasses all checks.
    function withdraw(Signature[] calldata sigs) public {
        // Fix: require(sigs.length > 0, "No signatures provided");
        for (uint256 i = 0; i < sigs.length; i++) {
            verifySignatures(sigs[i]);
        }
        payable(msg.sender).transfer(1 ether);
    }

    receive() external payable {}
}
