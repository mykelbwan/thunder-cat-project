// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "./Interface/IMintable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC721/extensions/ERC721Enumerable.sol";
import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";

contract ThunderCatNft is
    IMintable,
    Ownable,
    ERC721Enumerable,
    ERC721URIStorage
{
    uint256 private constant MAX_TOKENS = 6000;
    uint256 public constant WALLET_MAX = 500;
    uint256 private numTokens;
    uint256 public mintPrice;
    string private baseTokenURI;
    bool public isMintable;
    bool public isRevealed;

    constructor(
        uint256 _price,
        address owner,
        string memory _baseTokenURI
    ) ERC721("Thunder Cat Nft", "TCN") Ownable(owner) {
        mintPrice = _price;
        baseTokenURI = _baseTokenURI;
        isMintable = false;
        isRevealed = false;
    }

    function mint(uint256 count) external payable {
        require(
            MAX_TOKENS >= count + numTokens,
            "Cannot mint more than max supply"
        );

        if (msg.sender != owner()) {
            require(isMintable, "Minting paused");
            require(
                WALLET_MAX >= count + balanceOf(msg.sender),
                "Already at max wallet supply"
            );
            require(count * mintPrice == msg.value, "Invalid payment amount");
            (bool success, ) = payable(owner()).call{value: msg.value}("");
            require(success, "Failed to send payment");
        }

        for (uint256 i = 0; i < count; i++) {
            numTokens++;
            uint256 nftId = numTokens;
            _safeMint(msg.sender, nftId);
        }
    }

    function mintableCount(address addr) external view returns (uint256) {
        if (isMintable && numTokens < MAX_TOKENS) {
            uint256 maxMints = (addr == owner())
                ? MAX_TOKENS - numTokens
                : WALLET_MAX - balanceOf(addr);
            return
                (maxMints + numTokens > MAX_TOKENS)
                    ? (MAX_TOKENS - numTokens)
                    : maxMints;
        }
        return 0;
    }

    function tokenURI(
        uint256 tokenId
    )
        public
        view
        virtual
        override(ERC721, ERC721URIStorage)
        returns (string memory)
    {
        require(tokenId <= numTokens, "Non-existent token");
        if (!isRevealed) {
            return string.concat(_baseURI(), "metadata.json");
        }
        string memory uri = super.tokenURI(tokenId);
        return string.concat(uri, ".json");
    }

    function updatePrice(uint256 _price) external onlyOwner {
        mintPrice = _price;
    }

    function setMintable() external onlyOwner {
        isMintable = !isMintable;
    }

    function setReveal() external onlyOwner {
        isRevealed = !isRevealed;
    }

    function setBaseURI(string memory baseURI) external onlyOwner {
        baseTokenURI = baseURI;
    }

    function supportsInterface(
        bytes4 interfaceId
    )
        public
        view
        virtual
        override(ERC721Enumerable, ERC721URIStorage)
        returns (bool)
    {
        return super.supportsInterface(interfaceId);
    }

    function _update(
        address dest,
        uint256 nftId,
        address auth
    ) internal virtual override(ERC721Enumerable, ERC721) returns (address) {
        if (
            dest != address(owner()) &&
            dest != address(0) &&
            numTokens < MAX_TOKENS
        ) {
            require(
                WALLET_MAX >= balanceOf(dest) + 1,
                "Wallet limit would be exceeded"
            );
        }

        return super._update(dest, nftId, auth);
    }

    function _increaseBalance(
        address account,
        uint128 value
    ) internal virtual override(ERC721Enumerable, ERC721) {
        super._increaseBalance(account, value);
    }

    function _baseURI() internal view override returns (string memory) {
        return baseTokenURI;
    }
}
