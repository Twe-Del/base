// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";

contract FunNFT_CustomName is ERC721URIStorage {
    uint256 public nextId;
    mapping(uint256 => string) public names;

    constructor() ERC721("Fun Character NFT", "CHAR") {}

    function mint(string memory name, string memory uri) external {
        _safeMint(msg.sender, nextId);
        _setTokenURI(nextId, uri);
        names[nextId] = name;
        nextId++;
    }
}
