// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract FunToken_ReflectionAuto is ERC20 {
    string[] private pool = ["REF","SHR","FLW","RRD","EQL","SPN","DRO","BLN","ECO","LOV"];
    uint256 public reflectionBps = 80; // 0.8%

    constructor(uint256 supply)
        ERC20("Fun Auto Reflect Token", _pickSymbol())
    {
        _mint(msg.sender, supply * 10 ** decimals());
    }

    function _update(address from, address to, uint256 value) internal override {
        if(from != address(0) && to != address(0)) {
            uint256 fee = (value * reflectionBps) / 10000;
            uint256 send = value - fee;

            // Pool is this contract → later distribute
            super._update(from, address(this), fee);
            super._update(from, to, send);
        } else {
            super._update(from, to, value);
        }
    }

    function distribute() external {
        uint256 amount = balanceOf(address(this));
        if(amount > 0) super._update(address(this), address(0), amount);
    }

    function _pickSymbol() internal view returns(string memory){
        return pool[
            uint256(keccak256(abi.encodePacked(block.timestamp,msg.sender,block.prevrandao)))
            % pool.length
        ];
    }
}
