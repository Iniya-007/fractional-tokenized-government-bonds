// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/*
 * FractionalBond
 * Stores bond details and basic investment records.
 */

contract FractionalBond {
    uint256 public principal;
    uint256 public interestRate; // in percentage (e.g., 7 = 7%)
    uint256 public durationInYears;

    mapping(address => uint256) public investments;

    constructor(
        uint256 _principal,
        uint256 _interestRate,
        uint256 _durationInYears
    ) {
        principal = _principal;
        interestRate = _interestRate;
        durationInYears = _durationInYears;
    }

    function invest() public payable {
        investments[msg.sender] += msg.value;
    }

    function calculateMaturityAmount(uint256 amount)
        public
        view
        returns (uint256)
    {
        uint256 interest = (amount * interestRate * durationInYears) / 100;
        return amount + interest;
    }
}
