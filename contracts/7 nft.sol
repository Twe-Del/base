// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";

contract FunNFT_ClaimTicket is ERC721URIStorage {
    mapping(address => bool) public claimed;
    uint256 public nextId;
    string public baseURI;

    constructor(string memory _baseURI) ERC721("Fun Claim Ticket", "TCKT") {
        baseURI = _baseURI;
    }

    function claim() external {
        require(!claimed[msg.sender], "already claimed");
        claimed[msg.sender] = true;
        _safeMint(msg.sender, nextId);
        _setTokenURI(nextId, baseURI);
        nextId++;
    }
}
