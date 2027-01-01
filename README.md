![The vault can only burn. Withdraw, admin, pause, upgrade: none. burn(): creator wallet only.](.github/assets/vault.jpg)

# SOREYA Vault

**The contract that holds $SORE deposited on SOREYA. It has one action: burn.**

| | |
|---|---|
| Contract | [`0xa8424c7ee397E36ba5f5ABd274b43275c5106198`](https://www.oklink.com/x-layer/evm/address/0xa8424c7ee397e36ba5f5abd274b43275c5106198/contract), X Layer mainnet |
| Source | Verified on OKLink and [Sourcify](https://repo.sourcify.dev/196/0xa8424c7ee397E36ba5f5ABd274b43275c5106198) (exact match) |
| Token | $SORE, [`0xBE8BD43cF1258C0Eb0fFB162c68c2De209434d9f`](https://www.oklink.com/x-layer/evm/token/0xbe8bd43cf1258c0eb0ffb162c68c2de209434d9f) |
| Who can burn | `0x001Ded8c50a864eB4ec9B8C45715505d42B37103`, fixed at deployment |
| Status | Deployed. $SORE deposits on soreya.run are **not open yet** |

> [!WARNING]
> Don't send tokens to the vault yourself. Nothing can be taken out, and before deposits open no credit can be given for them.

## What it can and can't do

| Action | Possible? |
|---|---|
| Burn all $SORE inside | Yes, only by the creator wallet |
| Withdraw, by anyone, including SOREYA | No |
| Change the creator or the token | No |
| Pause or upgrade | No |
| Recover another token sent by mistake | No, it is stuck for good |

$SORE has no burn function of its own, so `burn()` sends the whole balance to `0x000000000000000000000000000000000000dEaD`, an address nobody holds a key for. Total supply as reported by the token doesn't change.

Nothing forces the creator to burn on a schedule. Until they do, the $SORE stays in the vault.

## Where it fits

![The SOREYA flywheel: 50% GPU cashback, 20% USDC rewards for GPU renters, 30% credit for $SORE deposits](.github/assets/flywheel.jpg)

This is the plan for the trading fees SOREYA receives:

| Share | Use |
|---|---|
| 50% | Cashback for GPU rentals, as credit |
| 20% | USDC rewards for GPU renters |
| 30% | Backs the credit given for deposited $SORE |

Once deposits open, a deposit works like this:

1. You send $SORE to the vault from the Credits page.
2. SOREYA checks the transfer on the chain and adds credit for GPUs and AI, at the lowest hourly price from a day before the transfer.
3. The creator burns what the vault holds.

That credit can be spent, not withdrawn. Rewards, cashback and deposits each stop when the USDC set aside for them runs out. The split happens in SOREYA's own ledger, not in this contract, and can change. Availability depends on your country.

## Check it yourself

```bash
cast call 0xa8424c7ee397E36ba5f5ABd274b43275c5106198 "token()(address)" --rpc-url https://rpc.xlayer.tech
cast call 0xa8424c7ee397E36ba5f5ABd274b43275c5106198 "creator()(address)" --rpc-url https://rpc.xlayer.tech
```

Run the tests against the real $SORE on a fork, with [Foundry](https://getfoundry.sh):

```bash
git clone --depth 1 https://github.com/foundry-rs/forge-std lib/forge-std
forge test --fork-url https://rpc.xlayer.tech
```

Without `--fork-url` the tests are skipped.

## Limits

- The contract is not audited. Verified source means the code shown is the code running, not that someone reviewed it.
- SOREYA controls the split, the price rule and when deposits are open.
- $SORE is a memecoin. Its price can fall to zero, and holding it pays nothing by itself.

## In this repository

| Path | Contents |
|---|---|
| [`src/SoreyaVault.sol`](src/SoreyaVault.sol) | The deployed contract, MIT |
| [`test/SoreyaVault.fork.t.sol`](test/SoreyaVault.fork.t.sol) | Its tests, MIT |
| [`deployments/196-SoreyaVault.json`](deployments/196-SoreyaVault.json) | Deployment record |

[soreya.run](https://soreya.run) · [x.com/soreyarun](https://x.com/soreyarun)
