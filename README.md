# HackQuest Solidity Study Codebase

A complete, well-documented Solidity codebase covering every HackQuest lesson topic. Built for Foundry.

---

## Project Structure

```
src/
├── constants/              # Constant & immutable variables
├── loops/                  # Loop control: continue, break
├── functions/              # Payable, msg.value, block globals
├── events/                 # Event define, emit, indexed
├── modifiers/              # Modifier define, _, usage, multiple
├── error_handling/         # revert, custom errors, assert, try/catch
├── libraries/              # Library define, call, using-for
├── inheritance/            # is, constructor, override, virtual, super, multiple
├── interfaces/             # Interface define, functions, inheritance, usage
├── abstract_contracts/     # Abstract contract pattern
├── hashing/                # keccak256
├── special_functions/      # receive, fallback, selfdestruct
├── time_units/             # seconds, minutes, hours, days, weeks
├── abi_encoding/           # abi.encode/decode, signatures, selectors
├── low_level_calls/        # call, delegatecall
├── msg_globals/            # msg.data
├── nft_project/            # Full ERC721 NFT + Foundry tests
├── erc20_project/          # Full ERC20 token + Foundry tests
├── forked_testing/         # Mainnet fork tests (PEPE transfer)
├── flashloan_attacks/      # Flash loan vulnerability example
├── reentrancy/             # Reentrancy attack + vulnerable contract
└── security_patterns/      # Access control, approve scam, tx.origin, etc.
```

---

## Quick Start

```bash
# Install Foundry
curl -L https://foundry.paradigm.xyz | bash
foundryup

# Install dependencies
forge install foundry-rs/forge-std
forge install transmissions11/solmate
forge install OpenZeppelin/openzeppelin-contracts

# Build
forge build

# Run tests
forge test

# Run fork tests (requires RPC URL)
forge test --fork-url $MAINNET_RPC_URL --match-contract PEPETransferTest
```

---

## Topic Index

### 1. Constants & Immutables

| File | Concept |
|------|---------|
| `constants/ConstantExample.sol` | `constant` — compile-time value, saves gas |
| `constants/ImmutableExample.sol` | `immutable` — set once in constructor, then fixed |

**Key difference:** `constant` must be known at compile time. `immutable` can be set in the constructor.

---

### 2. Loop Control

| File | Concept |
|------|---------|
| `loops/ContinueExample.sol` | `continue` — skip current iteration |
| `loops/BreakExample.sol` | `break` — exit loop immediately |

---

### 3. Functions & Block Globals

| File | Concept |
|------|---------|
| `functions/PayableExample.sol` | `payable` — function can receive ETH |
| `functions/MsgValueExample.sol` | `msg.value` — wei amount sent with call |
| `functions/PaymentExample.sol` | `{value: N}` — send ETH with a function call |
| `functions/BlockNumberExample.sol` | `block.number` — current block height |
| `functions/BlockTimestampExample.sol` | `block.timestamp` — seconds since Unix epoch |

---

### 4. Events

| File | Concept |
|------|---------|
| `events/DefineEvent.sol` | `event` declaration |
| `events/EmitEvent.sol` | `emit` — broadcast an event |
| `events/IndexedEvent.sol` | `indexed` — makes parameter filterable off-chain |

**Note:** Up to 3 parameters per event can be `indexed`. Indexed params are stored as topics in the log.

---

### 5. Modifiers

| File | Concept |
|------|---------|
| `modifiers/DefineModifier.sol` | Basic modifier definition |
| `modifiers/UnderscoreModifier.sol` | `_` — where the function body runs |
| `modifiers/UsageModifier.sol` | Applying a modifier to a function |
| `modifiers/MultipleModifiers.sol` | Chaining multiple modifiers (left-to-right) |

---

### 6. Error Handling

| File | Concept |
|------|---------|
| `error_handling/RevertExample.sol` | `revert()` — abort with message |
| `error_handling/ErrorDefinition.sol` | `error` — custom error type (gas efficient) |
| `error_handling/RevertError.sol` | `revert CustomError(...)` |
| `error_handling/AssertExample.sol` | `assert` — invariant check, consumes all gas on fail |
| `error_handling/TryCatchBasic.sol` | `try/catch` for external calls |
| `error_handling/TryCatchReturn.sol` | Capturing return values from try |
| `error_handling/TryCatchError.sol` | `catch Error(string)` — catches require/revert strings |
| `error_handling/TryCatchBytes.sol` | `catch (bytes memory)` — catches panic/low-level errors |

**When to use each:**
- `require` — validate inputs/conditions (refunds remaining gas)
- `revert` — same as require but more flexible
- `assert` — check invariants that should never fail (consumes all gas)
- Custom `error` — most gas efficient, use with revert

---

### 7. Libraries

| File | Concept |
|------|---------|
| `libraries/DefineLibrary.sol` | `library` keyword — stateless reusable functions |
| `libraries/CallLibrary.sol` | Direct call: `LibraryName.function()` |
| `libraries/UsingForLibrary.sol` | `using LibName for Type` — attach methods to a type |

---

### 8. Inheritance

| File | Concept |
|------|---------|
| `inheritance/ContractInheritance.sol` | `contract Child is Parent` |
| `inheritance/ConstructorInheritance.sol` | Calling parent constructor |
| `inheritance/VirtualExample.sol` | `virtual` — marks function as overridable |
| `inheritance/OverrideExample.sol` | `override` — replaces parent implementation |
| `inheritance/SuperExample.sol` | `super.fn()` — call parent's version |
| `inheritance/MultipleInheritance.sol` | `contract A is Mom, Dad` — C3 linearization |

---

### 9. Interfaces

| File | Concept |
|------|---------|
| `interfaces/DefineInterface.sol` | `interface` — signature-only contract |
| `interfaces/InterfaceFunction.sol` | Functions in interfaces are implicitly `external` |
| `interfaces/InterfaceInheritance.sol` | Contract must implement all interface functions |
| `interfaces/InterfaceUsage.sol` | Cast address to interface to call external contract |

---

### 10. Abstract Contracts

| File | Concept |
|------|---------|
| `abstract_contracts/AbstractContract.sol` | `abstract` — cannot be deployed, mix of implemented + unimplemented |

**Interface vs Abstract:**
- Interface: no state, no implementation, all external
- Abstract: can have state, partial implementation, any visibility

---

### 11. Hashing

| File | Concept |
|------|---------|
| `hashing/KeccakExample.sol` | `keccak256(bytes)` — returns `bytes32` hash |

---

### 12. Special Functions

| File | Concept |
|------|---------|
| `special_functions/ReceiveExample.sol` | `receive()` — triggered by plain ETH transfers |
| `special_functions/FallbackExample.sol` | `fallback()` — triggered by unknown function calls |
| `special_functions/SelfDestructExample.sol` | `selfdestruct(addr)` — destroy contract, send ETH |

**ETH receive flow:**
```
ETH sent to contract
    ├── msg.data is empty → receive()
    └── msg.data is not empty → fallback()
```

---

### 13. Time Units

| File | Concept |
|------|---------|
| `time_units/TimeExample.sol` | `1 seconds`, `1 minutes`, `1 hours`, `1 days`, `1 weeks` |

---

### 14. ABI Encoding

| File | Concept |
|------|---------|
| `abi_encoding/AbiEncode.sol` | `abi.encode(...)` — padded ABI encoding |
| `abi_encoding/AbiDecode.sol` | `abi.decode(bytes, (types))` — decode bytes |
| `abi_encoding/FunctionSignature.sol` | Signature = `"fnName(type1,type2)"` |
| `abi_encoding/FunctionSelector.sol` | Selector = first 4 bytes of `keccak256(signature)` |
| `abi_encoding/EncodeWithSignature.sol` | `abi.encodeWithSignature(sig, args...)` |
| `abi_encoding/EncodeWithSelector.sol` | `abi.encodeWithSelector(selector, args...)` |

---

### 15. Low-Level Calls

| File | Concept |
|------|---------|
| `low_level_calls/CallExample.sol` | `.call(data)` — returns `(bool, bytes)`, no revert on failure |
| `low_level_calls/DelegateCallExample.sol` | `.delegatecall(data)` — runs target code in caller's context |

**Warning:** `delegatecall` uses the caller's storage. Storage layout must match between proxy and implementation.

---

### 16. msg Globals

| File | Concept |
|------|---------|
| `msg_globals/MsgDataExample.sol` | `msg.data` — raw calldata (selector + encoded args) |

---

### 17. NFT Project

| File | Concept |
|------|---------|
| `nft_project/NFT.sol` | Full ERC721 using solmate, with mint price and max supply |
| `nft_project/test/NFT.t.sol` | Foundry tests: revert on no payment, zero address, tokenURI |

---

### 18. ERC20 Project

| File | Concept |
|------|---------|
| `erc20_project/MyToken.sol` | ERC20 + Ownable using OpenZeppelin |
| `erc20_project/test/MyToken.t.sol` | Foundry tests: mint, transfer, access control |

---

### 19. Forked Testing

| File | Concept |
|------|---------|
| `forked_testing/PEPETransferTest.sol` | Impersonate whale, test real PEPE transfer on mainnet fork |
| `forked_testing/fork_config/ForkExample.sol` | `vm.createFork`, `vm.selectFork` helpers |

Run with:
```bash
forge test --fork-url $MAINNET_RPC_URL --match-contract PEPETransferTest -vvv
```

---

### 20. Security Patterns & Vulnerabilities

| File | Vulnerability | Fix |
|------|--------------|-----|
| `security_patterns/AccessControl.sol` | Public `changeOwner` — anyone can take ownership | Add `require(msg.sender == owner)` |
| `security_patterns/ApproveScam.sol` | Infinite ERC20 approval drained by attacker | Only approve exact amounts; use permit |
| `security_patterns/ContractAccountCheck.sol` | `extcodesize == 0` during constructor bypasses check | Don't rely on extcodesize alone |
| `security_patterns/TxOrigin.sol` | `tx.origin` phishing — intermediary contract tricks owner | Use `msg.sender` for auth |
| `security_patterns/PrivateVariables.sol` | `private` vars readable via `eth_getStorageAt` | Never store secrets on-chain |
| `security_patterns/RoundingErrors.sol` | Division before multiplication truncates to 0 | Multiply first, then divide |
| `security_patterns/ProxySlotOverwrite.sol` | Implementation storage collides with proxy slot | Use EIP-1967 random storage slots |
| `security_patterns/EmptyLoop.sol` | Empty array bypasses all loop checks | `require(arr.length > 0)` before loop |

---

### 21. Flash Loan Attacks

| File | Concept |
|------|---------|
| `flashloan_attacks/FlashLoanLenderVuln.sol` | Arbitrary external call before repayment check enables fund theft |

---

### 22. Reentrancy

| File | Concept |
|------|---------|
| `reentrancy/ReentrancyExample.sol` | Vulnerable EtherStore + Attack contract demonstrating drain |

**Fix pattern (Checks-Effects-Interactions):**
```solidity
function withdraw() public {
    uint256 bal = balances[msg.sender];
    require(bal > 0);
    balances[msg.sender] = 0;          // Effect FIRST
    (bool sent, ) = msg.sender.call{value: bal}(""); // Interaction LAST
    require(sent);
}
```

---

## Foundry Cheatsheet

```bash
forge build                          # Compile all contracts
forge test                           # Run all tests
forge test -vvv                      # Verbose output
forge test --match-test test_Mint    # Run specific test
forge test --fork-url $RPC_URL       # Fork mainnet
forge coverage                       # Coverage report
cast call <addr> "fn()" --rpc-url $RPC_URL   # Call contract
cast storage <addr> 0                # Read storage slot 0
```

---

## Dependencies (foundry.toml)

```toml
[profile.default]
src = "src"
out = "out"
libs = ["lib"]

[dependencies]
forge-std = { version = "1", git = "https://github.com/foundry-rs/forge-std" }
solmate = { version = "6", git = "https://github.com/transmissions11/solmate" }
openzeppelin-contracts = { version = "5", git = "https://github.com/OpenZeppelin/openzeppelin-contracts" }
```
