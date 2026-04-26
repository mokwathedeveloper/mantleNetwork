// SPDX-License-Identifier: MIT
// Concept: Mainnet fork testing – interact with real deployed contracts.
// Description: Uses vm.startPrank to impersonate a whale and test a real ERC20 transfer.
// Lesson: HackQuest - Forked Testing
// Run with: forge test --fork-url <MAINNET_RPC_URL> --match-contract PEPETransferTest

pragma solidity 0.8.20;

import {Test, console} from "forge-std/Test.sol";

interface IERC20 {
    function balanceOf(address) external view returns (uint256);
    function transfer(address, uint256) external returns (bool);
    function decimals() external view returns (uint8);
}

contract PEPETransferTest is Test {
    IERC20 pepe;

    // Binance hot wallet (PEPE whale)
    address myAddress = 0xF977814e90dA44bFA03b6295A0616a897441aceC;
    // vitalik.eth
    address recipient = 0xd8dA6BF26964aF9D7eEd9e03E53415D37aA96045;
    address pepeAddress = 0x6982508145454Ce325dDbE47a25d4ec3d2311933;

    function setUp() public {
        pepe = IERC20(pepeAddress);
        vm.startPrank(myAddress);
    }

    function testPEPETransfer() public {
        uint256 balanceBefore = pepe.balanceOf(recipient);
        console.log("PEPE balance before:", balanceBefore);

        pepe.transfer(recipient, 10_000_000);

        uint256 balanceAfter = pepe.balanceOf(recipient);
        console.log("PEPE balance after:", balanceAfter);

        assertEq(balanceAfter, balanceBefore + 10_000_000, "Transfer amount mismatch");
    }
}
