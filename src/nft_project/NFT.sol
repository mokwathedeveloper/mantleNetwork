// SPDX-License-Identifier: UNLICENSED
// Concept: Full ERC721 NFT contract using solmate + OpenZeppelin
// Lesson: HackQuest - NFT Project

pragma solidity 0.8.20;

import "solmate/tokens/ERC721.sol";
import "openzeppelin-contracts/contracts/utils/Strings.sol";

error MintPriceNotPaid();
error MaxSupply();
error NonExistentTokenURI();

contract NFT is ERC721 {
    using Strings for uint256;

    uint256 public currentTokenId;
    string public baseURI;
    uint256 public constant MAX_CAPACITY = 10_000;
    uint256 public constant MINT_PRICE = 0.05 ether;

    constructor(
        string memory _name,
        string memory _symbol,
        string memory _baseURI
    ) ERC721(_name, _symbol) {
        baseURI = _baseURI;
    }

    /// @notice Mint a new NFT to `recipient`. Requires exact MINT_PRICE payment.
    function mintTo(address recipient) public payable returns (uint256) {
        if (msg.value != MINT_PRICE) revert MintPriceNotPaid();

        uint256 newItemId = ++currentTokenId;
        if (newItemId > MAX_CAPACITY) revert MaxSupply();

        _safeMint(recipient, newItemId);
        return newItemId;
    }

    /// @notice Returns the metadata URI for a given tokenId.
    function tokenURI(uint256 tokenId) public view virtual override returns (string memory) {
        if (ownerOf(tokenId) == address(0)) revert NonExistentTokenURI();

        if (bytes(baseURI).length > 0) {
            return string(abi.encodePacked(baseURI, tokenId.toString()));
        }
        return "";
    }
}
