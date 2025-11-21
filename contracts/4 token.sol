// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract FunToken_Bonded is ERC20Burnable, Ownable {
    string[] private pool = ["BND","PWR","ECO","EVO","GRW","RSE","MOX","LIV","LFE","ORG"];

    constructor(uint256 supply)
        ERC20("Fun Bonded Token", _pickSymbol())
        Ownable(msg.sender)
    {
        _mint(msg.sender, supply * 10 ** decimals());
    }

    function _pickSymbol() internal view returns(string memory){
        return pool[
            uint256(keccak256(abi.encodePacked(block.timestamp,msg.sender,block.prevrandao)))
            % pool.length
        ];
    }
}
