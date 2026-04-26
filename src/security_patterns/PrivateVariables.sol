// SPDX-License-Identifier: MIT
// Concept: Private variables are NOT truly private on-chain.
// Description: All contract storage is publicly readable from the blockchain.
//              `private` only prevents other contracts from reading it via Solidity.
//              Anyone can read storage slots directly using eth_getStorageAt.
// Lesson: HackQuest - Security - Private Variables

pragma solidity ^0.8.0;

contract PrivateVarExample {
    // This is NOT secret — readable via eth_getStorageAt(address, 0)
    uint256 private myPrivateVar;

    constructor(uint256 _initialValue) {
        myPrivateVar = _initialValue;
    }
}
