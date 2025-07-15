# **Token Launcher (TL) — Inspired by Pump.fun**

## Overview

**Token Launcher (TL)** is an autonomous smart contract system for launching ERC-20 tokens on the **Ink Network**. Inspired by Pump.fun, TL allows any user to deploy a token instantly with no permission or manual approval.


## Fee Structure & Rewards

Upon deploying a token, TL automatically creates a **1% fee Uniswap V3 pool on Base**. Each time a swap occurs in this pool, TL collects a 1% fee and distributes it as follows:

* **20%** of all swap fees → **Token Launcher Team**
* **80%** → Split between the **token creator** and the **interface provider**
  *(This fee split is immutable once the token is deployed)*


## Deployed Contracts

**Network:** Ink Network Sepolia

| Contract                   | Address                                                                                                                                               |
| -------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Token Launcher Factory** | [0x44a46a44AAa089b6Ee2CB3f8B8Afa4BcAB57B099](https://explorer-sepolia.inkonchain.com/address/0xB576724dAa567dfaF0DF14d61b70d35141044d19?tab=contract) |
| **LpLocker V2**            | [0x3fC1F17c0E7013211cdDfD438Cc812fcc6b7EFcF](https://explorer-sepolia.inkonchain.com/address/0x3fC1F17c0E7013211cdDfD438Cc812fcc6b7EFcF?tab=contract) |
| **Token Launcher Vault**   | [0x9aa34B9383416daFF1F87dEc36Ff2a66a6Ec33a2](https://explorer-sepolia.inkonchain.com/address/0x9aa34B9383416daFF1F87dEc36Ff2a66a6Ec33a2?tab=contract) |
