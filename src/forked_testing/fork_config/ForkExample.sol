// SPDX-License-Identifier: MIT
// Concept: Foundry fork configuration helpers
// Description: Shows how to create and select forks programmatically in tests.
// Lesson: HackQuest - Forked Testing Config

pragma solidity 0.8.20;

import {Test} from "forge-std/Test.sol";

contract ForkExample is Test {
    uint256 mainnetFork;
    uint256 optimismFork;

    // Fork URLs are read from environment variables (set in .env or foundry.toml).
    string MAINNET_RPC_URL = vm.envString("MAINNET_RPC_URL");

    function setUp() public {
        // Create a fork at the latest block.
        mainnetFork = vm.createFork(MAINNET_RPC_URL);
    }

    function testForkIsActive() public {
        vm.selectFork(mainnetFork);
        assertEq(vm.activeFork(), mainnetFork);
    }
}
