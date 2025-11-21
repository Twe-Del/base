// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title SimpleNFT - простой NFT контракт с авто-инкрементом токенов
contract SimpleNFT {
    string public name = "SimpleNFT";
    string public symbol = "SNFT";

    uint256 private _nextTokenId = 1;
    address public owner;

    mapping(uint256 => address) private _owners;
    mapping(address => uint256) private _balances;
    mapping(uint256 => string) private _tokenURIs;

    event Transfer(address indexed from, address indexed to, uint256 indexed tokenId);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    modifier exists(uint256 tokenId) {
        require(_owners[tokenId] != address(0), "Token does not exist");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function balanceOf(address account) external view returns (uint256) {
        require(account != address(0), "Zero address");
        return _balances[account];
    }

    function ownerOf(uint256 tokenId) public view exists(tokenId) returns (address) {
        return _owners[tokenId];
    }

    function tokenURI(uint256 tokenId) external view exists(tokenId) returns (string memory) {
        return _tokenURIs[tokenId];
    }

    /// @notice Минт NFT только владельцем контракта
    /// @param to кому минтим
    /// @param uri строка с метаданными (ipfs / url)
    function mint(address to, string memory uri) external onlyOwner returns (uint256) {
        require(to != address(0), "Mint to zero address");

        uint256 tokenId = _nextTokenId;
        _nextTokenId++;

        _owners[tokenId] = to;
        _balances[to] += 1;
        _tokenURIs[tokenId] = uri;

        emit Transfer(address(0), to, tokenId);
        return tokenId;
    }

    /// @notice Простая передача NFT (без safeTransfer, чисто для обучения)
    function transferFrom(address from, address to, uint256 tokenId) external exists(tokenId) {
        require(msg.sender == from || msg.sender == owner, "Not authorised");
        require(ownerOf(tokenId) == from, "Not owner of token");
        require(to != address(0), "Transfer to zero");

        _balances[from] -= 1;
        _balances[to] += 1;
        _owners[tokenId] = to;

        emit Transfer(from, to, tokenId);
    }
}