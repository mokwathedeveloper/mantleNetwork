// SPDX-License-Identifier: UNLICENSED
// Concept: Foundry tests for the NFT contract
// Lesson: HackQuest - NFT Project Tests

pragma solidity 0.8.20;

import "forge-std/Test.sol";
import "../NFT.sol";

contract NFTTest is Test {
    NFT private nft;

    function setUp() public {
        nft = new NFT("NFT_tutorial", "TUT", "baseUri/");
    }

    function test_RevertMintWithoutValue() public {
        vm.expectRevert(MintPriceNotPaid.selector);
        nft.mintTo(address(1));
    }

    function test_MintPricePaid() public {
        nft.mintTo{value: 0.05 ether}(address(1));
        assertEq(nft.ownerOf(1), address(1));
    }

    function test_RevertMintToZeroAddress() public {
        vm.expectRevert("INVALID_RECIPIENT");
        nft.mintTo{value: 0.05 ether}(address(0));
    }

    function test_TokenURI() public {
        nft.mintTo{value: 0.05 ether}(address(1));
        assertEq(nft.tokenURI(1), "baseUri/1");
    }
}
