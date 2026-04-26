// SPDX-License-Identifier: MIT
// Concept: Foundry tests for the ERC20 MyToken contract
// Lesson: HackQuest - ERC20 Project Tests

pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../MyToken.sol";

contract MyTokenTest is Test {
    MyToken public token;
    address alice = address(0x123);
    address bob = address(0x456);

    function setUp() public {
        token = new MyToken();
    }

    function test_InitialSupply() public {
        assertEq(token.totalSupply(), 10000 * 10 ** token.decimals());
    }

    function test_Mint() public {
        token.mint(alice, 1000);
        assertEq(token.balanceOf(alice), 1000);
    }

    function test_Transfer() public {
        token.transfer(bob, 500);
        assertEq(token.balanceOf(bob), 500);
    }

    function test_RevertMintNotOwner() public {
        vm.prank(alice);
        vm.expectRevert();
        token.mint(alice, 1000);
    }
}
