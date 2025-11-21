// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract FunToken_AntiDump is ERC20, Ownable {
    string[] private pool = ["ADP","STB","PRT","SFS","HLD","SAV","UPD","NRM","WAL","GRD"];
    uint256 public dumpLimitBps = 300; // 3% макс за раз
    uint256 public dumpTaxBps = 600; // 6%

    constructor(uint256 supply)
        ERC20("Fun AntiDump Token", _pickSymbol())
        Ownable(msg.sender)
    {
        _mint(msg.sender, supply * 10 ** decimals());
    }

    function setDumpLimit(uint256 v) external onlyOwner { dumpLimitBps = v; }
    function setDumpTax(uint256 v) external onlyOwner { dumpTaxBps = v; }

    function _update(address from, address to, uint256 value) internal override {
        if(from != address(0) && to != address(0)) {
            uint256 maxAllowed = (totalSupply() * dumpLimitBps) / 10000;
            if(value > maxAllowed) {
                uint256 fee = (value * dumpTaxBps) / 10000;
                uint256 send = value - fee;
                super._update(from, owner(), fee);
                super._update(from, to, send);
                return;
            }
        }
        super._update(from, to, value);
    }

    function _pickSymbol() internal view returns(string memory){
        return pool[
            uint256(keccak256(abi.encodePacked(block.timestamp,msg.sender,block.prevrandao)))
            % pool.length
        ];
    }
}
