# Solidity ATM Smart Contract

A decentralized ATM application built with Solidity and deployed on the Sepolia Testnet.

## Features
- **Deposit:** Users can send ETH to the contract to increase their balance.
- **Withdraw:** Users can withdraw their available balance.
- **Balance Tracking:** Mapping-based state management for user funds.
- **Owner Controls:** The contract owner can pause and unpause ATM operations.

## Deployment Details
- **Network:** Sepolia Testnet
- **Contract Address:** 0x76Ef4592296df5A86c0546057B0F04aB9Eb3fbAF
- **Compiler:** Solidity 0.8.18 (to ensure EVM compatibility)

## How to Interact
1. Connect MetaMask to Sepolia.
2. Call `deposit` with a specified Value to add funds.
3. Call `checkBalance` to see your current holdings in Wei.
4. (Owner Only) Use `togglePause` to enable or disable ATM functionality.
