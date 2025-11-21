// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract FunNFT_Classes is ERC721URIStorage, Ownable {
    uint256 public nextId;
    mapping(uint256 => string) public rarity;

    constructor() ERC721("Fun Class NFT", "CLSS") Ownable(msg.sender) {}

    function mint(address to, string memory uri, string memory className) external onlyOwner {
        _safeMint(to, nextId);
        _setTokenURI(nextId, uri);
        rarity[nextId] = className;
        nextId++;
    }
}
