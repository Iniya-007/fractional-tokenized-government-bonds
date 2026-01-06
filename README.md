# Fractional Tokenized Government Bonds (RWA)

This repository contains proof-of-concept smart contracts for a blockchain-based
platform that enables fractional investment in government bonds.

## Problem Statement
Government bonds are safe financial instruments, but high minimum investment
amounts make them inaccessible to students, first-time investors, and small savers.

## Solution Overview
Our solution uses blockchain-based tokenization to divide government bonds into
small digital fractions. This allows users to invest small amounts using stablecoins
while ensuring transparency, trust, and price stability.

## Smart Contracts
- BondToken.sol  
  Represents fractional ownership of a government bond using ERC20-style tokens.

- FractionalBond.sol  
  Stores bond details such as principal, interest rate, duration, and manages
  investment records and maturity calculations.

## Note
These smart contracts are intended as a proof-of-concept to demonstrate the
core blockchain logic of the proposed solution. They are not production-ready
and are not deployed on a live network.

## Related Links
- UI/UX Prototype (Figma): https://scuff-pearl-77675435.figma.site/
