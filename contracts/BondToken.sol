// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/*
 * BondToken
 * Represents fractional ownership of a government bond.
 * Each token represents a small fraction of the bond.
 */

contract BondToken {
    string public name = "Fractional Government Bond Token";
    string public symbol = "FGB";
    uint8 public decimals = 18;

    uint256 public totalSupply;
    address public issuer;

    mapping(address => uint256) public balanceOf;

    constructor() {
        issuer = msg.sender;
    }

    function mint(address to, uint256 amount) public {
        require(msg.sender == issuer, "Only issuer can mint");
        balanceOf[to] += amount;
        totalSupply += amount;
    }
}
