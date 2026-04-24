# Mantle Network — Web3 Onboarding Implementation Guide

> Based on HackQuest lessons: MetaMask Setup · Network Configuration · Acquiring MNT · Deploying a Smart Contract

---

## Overview

This guide documents the end-to-end process of setting up a Web3 development environment on the **Mantle Network** — from wallet creation to holding testnet tokens. It is intended as a reference for developers onboarding to Mantle-based dApp development.

---

## Lesson 1 — Install MetaMask & Create a Wallet

### What is a Crypto Wallet?

A crypto wallet is a **Web3 identity and permissions manager**. It stores your cryptographic key pairs (public + private) and lets you:

- Connect to decentralized applications (dApps)
- Send and receive cryptocurrency
- Sign transactions on-chain

### Key Concepts

| Term | Description |
|---|---|
| Secret Recovery Phrase (SRP) | A 12–24 word master seed phrase generated at wallet creation. Controls all derived accounts. Never share it. |
| Private Key | Derived from the SRP. Signs transactions. Keep secret. |
| Public Address | Derived from the private key. Safe to share — this is your on-chain identity. |

### Installation Steps

1. Open a supported browser: **Chrome**, Firefox, Edge, Brave, or Opera.
2. Navigate to the browser's official extension store.
3. Search for **MetaMask** and install the official extension.
4. Follow the setup wizard to create a new wallet.
5. Write down and securely store your **Secret Recovery Phrase** offline.

> **Security Warning:** Only download MetaMask from the official browser extension store or [metamask.io](https://metamask.io). Third-party clones may capture your seed phrase during generation, compromising all associated assets.

### Outcome

A MetaMask wallet with one default Ethereum account, ready to interact with EVM-compatible networks.

---

## Lesson 2 — Configure the Mantle Network

### Why Mantle?

Mantle is an EVM-compatible Layer 2 network offering:

- Low gas fees
- Fast transaction finality
- Full compatibility with Ethereum tooling (Hardhat, ethers.js, wagmi, etc.)

### Adding Mantle to MetaMask

1. Open MetaMask → click the **network selector** (top-left).
2. Click **"Add network"**.
3. Select **"Add a network manually"**.
4. Fill in the network details below and click **Save**.

### Mantle Testnet (Sepolia) Network Config

```
Network Name:    Mantle Sepolia Testnet
RPC URL:         https://rpc.sepolia.mantle.xyz
Chain ID:        5003
Currency Symbol: MNT
Block Explorer:  https://explorer.sepolia.mantle.xyz
```

> **Note:** Network configuration details may change as the protocol iterates. Always verify against the [official Mantle documentation](https://docs.mantle.xyz).

### Outcome

MetaMask now lists Mantle as a selectable network. All subsequent transactions will be submitted to Mantle instead of Ethereum Mainnet.

---

## Lesson 3 — Acquire Testnet MNT Tokens

After switching to the Mantle network, your MNT balance starts at `0`. You need testnet MNT to pay gas fees and interact with contracts.

### Method 1 — HackQuest Faucet (Recommended)

1. Go to the HackQuest Mantle faucet page.
2. Paste your MetaMask wallet address.
3. Submit — tokens are sent directly to your wallet.

Fastest path, no prerequisites required.

---

### Method 2 — Mantle Official Faucet

This path bridges tokens from Ethereum Sepolia to Mantle. Follow these steps in order:

#### Step 1 — Get Sepolia ETH

Obtain SepoliaETH from any Ethereum Sepolia faucet (e.g., [sepoliafaucet.com](https://sepoliafaucet.com)).

#### Step 2 — Authenticate & Mint MNT on Sepolia

1. Open the [Mantle Faucet](https://faucet.testnet.mantle.xyz).
2. Authenticate with your **Twitter/X** account.
3. Connect your MetaMask wallet.
4. Switch MetaMask to the **Sepolia** network.
5. Click **Mint Mantle Token** — this mints MNT on Sepolia.

#### Step 3 — Bridge MNT to Mantle Testnet

1. Open the [Mantle Testnet Bridge](https://bridge.testnet.mantle.xyz).
2. Connect your wallet and ensure you are on **Sepolia**.
3. Deposit the MNT you minted.
4. Wait approximately **12 minutes** for the cross-chain transfer to finalize.

#### Step 4 — Verify Balance

1. Switch MetaMask back to **Mantle Sepolia Testnet**.
2. Your MNT balance should now reflect the bridged amount.

---

## Summary

```
[Install MetaMask]
       |
[Create Wallet — secure your SRP]
       |
[Add Mantle Network to MetaMask]
       |
[Switch active network → Mantle]
       |
[Acquire MNT via faucet or bridge]
       |
[Write & test contract in Remix VM]
       |
[Deploy contract to Mantle via MetaMask]
       |
[Verify deployment in Block Explorer]
```

---

## Lesson 4 — Deploy Your First Smart Contract on Mantle

### The Contract

A minimal HelloWorld contract that stores and exposes a greeting string.
Source: [`contracts/HelloWorld.sol`](./contracts/HelloWorld.sol)

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

contract HelloWorld {
    string public greeting;

    constructor() {
        greeting = "Hello, HackQuest!";
    }

    function getGreeting() public view returns (string memory) {
        return greeting;
    }

    function setGreeting(string memory _newGreeting) public {
        greeting = _newGreeting;
    }
}
```

### Contract Interface

| Function | Type | Description |
|---|---|---|
| `greeting` | `public` state var | Auto-generated getter for the stored string |
| `getGreeting()` | `view` | Returns the current greeting — no gas cost |
| `setGreeting(string)` | `public` | Updates the greeting — costs gas (state write) |

---

### Phase 1 — Test Locally with Remix VM

Before spending real testnet MNT, validate the contract in a sandboxed environment.

1. Open [Remix IDE](https://remix.ethereum.org).
2. Create a new file, paste the contract code, and save as `HelloWorld.sol`.
3. Go to the **Solidity Compiler** tab → select compiler version `0.8.17` → click **Compile**.
4. Go to the **Deploy & Run Transactions** tab.
5. Set **Environment** to `Remix VM (Shanghai)`.
6. Click **Deploy**.
7. Under **Deployed Contracts**, expand the contract and test:
   - Click `getGreeting` → should return `"Hello, HackQuest!"`
   - Enter a new string in `setGreeting` → click the button → call `getGreeting` again to confirm the update.

> **Why this matters:** Remix VM runs entirely in-browser with no real tokens. Catching bugs here costs nothing.

---

### Phase 2 — Deploy to Mantle Testnet

Once local tests pass, deploy to the live Mantle testnet.

1. In Remix, go to **Deploy & Run Transactions**.
2. Set **Environment** to `Injected Provider - MetaMask`.
3. MetaMask will prompt you to connect — approve it.
4. Confirm MetaMask is set to the **Mantle Sepolia Testnet** network.
5. Click **Deploy**.
6. MetaMask opens a transaction confirmation dialog showing estimated gas in MNT — click **Confirm**.
7. Wait for the transaction to be mined (usually a few seconds on Mantle).
8. The deployed contract address appears in Remix under **Deployed Contracts**. Copy it.

---

### Phase 3 — Verify in the Block Explorer

1. Open the [Mantle Sepolia Explorer](https://explorer.sepolia.mantle.xyz).
2. Paste your contract address into the search bar.
3. You will see:
   - The deployment transaction
   - Contract bytecode
   - All subsequent read/write interactions

This address is permanent — the contract now lives on the blockchain indefinitely.

---

### Deployment Checklist

```
[ ] Contract compiles without errors or warnings
[ ] getGreeting() returns expected value in Remix VM
[ ] setGreeting() updates state correctly in Remix VM
[ ] MetaMask connected to Mantle Sepolia Testnet
[ ] Sufficient MNT balance for gas
[ ] Deployment transaction confirmed on-chain
[ ] Contract address verified in Mantle Explorer
```

---

## Quick Reference

| Resource | URL |
|---|---|
| MetaMask | https://metamask.io |
| Mantle Docs | https://docs.mantle.xyz |
| Mantle Explorer (Testnet) | https://explorer.sepolia.mantle.xyz |
| Mantle Bridge (Testnet) | https://bridge.testnet.mantle.xyz |
| Mantle Faucet | https://faucet.testnet.mantle.xyz |
| Remix IDE | https://remix.ethereum.org |
| Mantle Explorer (Testnet) | https://explorer.sepolia.mantle.xyz |

---

## Key Takeaways

- Your **SRP is your master key** — losing it means losing access to all accounts permanently.
- MetaMask is a **permissions layer**, not a custodian — you own your keys.
- Mantle is **EVM-compatible**, so any Ethereum tooling works out of the box.
- Always use **testnet tokens** during development; never use real funds for testing.
- Network configs can change — always cross-reference the official docs before configuring.
- Always test contracts on a local/VM environment before deploying to a live network.
- A deployed contract is **permanent** — it cannot be deleted from the blockchain.
- Use a block explorer to verify every deployment; the contract address is your proof of deployment.
