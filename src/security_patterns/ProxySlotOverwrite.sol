// SPDX-License-Identifier: MIT
// Concept: Proxy storage slot collision vulnerability.
// Description: If the implementation contract's storage layout overlaps with
//              the proxy's _IMPLEMENTATION_SLOT, a delegatecall can overwrite
//              the implementation address, bricking or hijacking the proxy.
// Fix: Use EIP-1967 standardized storage slots (random keccak256 offsets).
// Lesson: HackQuest - Security - Proxy Slot Overwrite

pragma solidity ^0.8.18;

import "@openzeppelin/contracts/utils/Address.sol";
import "@openzeppelin/contracts/utils/StorageSlot.sol";

contract Proxy {
    // EIP-1967 style slot to avoid collision with implementation storage.
    bytes32 public constant _IMPLEMENTATION_SLOT = keccak256("_IMPLEMENTATION_SLOT");

    constructor(address implementation) {
        _setImplementation(implementation);
        Address.functionDelegateCall(
            implementation,
            abi.encodeWithSignature("initialize(address)", msg.sender)
        );
    }

    fallback() external payable {
        address implementation = _getImplementation();
        Address.functionDelegateCall(implementation, msg.data);
    }

    function _setImplementation(address newImplementation) private {
        StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT).value = newImplementation;
    }

    function _getImplementation() public view returns (address) {
        return StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT).value;
    }
}

contract Implementation {
    address private _owner; // slot 0 — must not collide with proxy slots

    function initialize(address owner) public {
        _owner = owner;
    }
}
