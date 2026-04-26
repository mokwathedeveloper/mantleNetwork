// SPDX-License-Identifier: MIT
// Concept: Emitting an event
// Description: Use `emit` to broadcast an event.
// Lesson: HackQuest - Event emit

pragma solidity ^0.8.17;

contract EmitEventContract {
    event LogData(uint value);

    function triggerLogData(uint _value) public {
        // Emit the event with the provided value.
        emit LogData(_value);
    }
}
