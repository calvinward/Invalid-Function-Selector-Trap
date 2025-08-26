# InvalidFunctionSelectorTrap

A security-focused smart contract trap designed to detect suspicious function calls with invalid or unexpected function selectors on ERC-20 tokens and similar contracts.

## Overview

The `InvalidFunctionSelectorTrap` is part of the Drosera security framework and monitors transaction calldata to identify potentially malicious function calls that don't match standard ERC-20 function selectors. This trap helps detect various attack vectors including fallback function exploitation, fake function selector attacks, and other suspicious contract interactions.

## How It Works

The trap maintains a whitelist of valid ERC-20 function selectors and triggers an alert when it detects:
- Function calls with invalid or non-standard selectors
- Calldata that's too short to contain a valid function selector
- Potential exploitation attempts targeting fallback functions

## Valid Function Selectors

The trap recognizes the following standard ERC-20 function selectors:

| Function | Selector | Description |
|----------|----------|-------------|
| `transfer(address,uint256)` | `0xa9059cbb` | Transfer tokens to another address |
| `approve(address,uint256)` | `0x095ea7b3` | Approve spending allowance |
| `transferFrom(address,address,uint256)` | `0x23b872dd` | Transfer tokens on behalf of another address |
| `balanceOf(address)` | `0x70a08231` | Get token balance of an address |
| `allowance(address,address)` | `0xdd62ed3e` | Get spending allowance |
| `permit(address,address,uint256,uint256,uint8,bytes32,bytes32)` | `0xd505accf` | EIP-2612 permit function |
| `totalSupply()` | `0x18160ddd` | Get total token supply |
| `name()` | `0x06fdde03` | Get token name |
| `symbol()` | `0x95d89b41` | Get token symbol |
| `decimals()` | `0x313ce567` | Get token decimals |

## Use Cases

### 1. **Fallback Function Exploitation Detection**
Detects attempts to call non-existent functions that would trigger fallback functions, which might contain malicious logic or unintended behavior.

**Example Scenario:**
- Attacker calls `0x12345678` selector on a token contract
- Trap triggers: "SUSPICIOUS: Invalid function selector detected"
- Prevents potential exploitation of poorly implemented fallback functions

### 2. **Fake Function Selector Attacks**
Identifies calls using fabricated function selectors that might be designed to confuse users or exploit contract vulnerabilities.

**Example Scenario:**
- Malicious contract calls token with selector `0xdeadbeef`
- Trap detects invalid selector and alerts security systems
- Protects against selector collision attacks or fake function calls

### 3. **Malformed Transaction Detection**
Catches transactions with insufficient calldata length that cannot contain valid function calls.

**Example Scenario:**
- Transaction sent with only 2 bytes of calldata
- Trap triggers: "SUSPICIOUS: Calldata too short for valid function selector"
- Identifies potential data corruption or malicious formatting

### 4. **Smart Contract Honeypot Detection**
Helps identify contracts that may be honeypots by detecting when they're called with non-standard function selectors.

**Example Scenario:**
- User interacts with suspicious token contract
- Contract receives call with unknown selector `0xbadcafe0`
- Trap alerts that non-standard function is being called
- Warns of potential honeypot or malicious contract

### 5. **DEX and DeFi Protocol Protection**
Monitors interactions with token contracts in DeFi protocols to ensure only legitimate ERC-20 functions are being called.

**Example Scenario:**
- DEX aggregator attempts to call token with selector `0x99999999`
- Trap detects invalid selector before transaction execution
- Prevents potential fund loss or contract exploitation

### 6. **Cross-Chain Bridge Security**
Validates that bridge contracts only interact with tokens using standard function selectors.

**Example Scenario:**
- Cross-chain bridge processes token transfer
- Bridge contract calls with non-standard selector
- Trap identifies potential bridge exploitation attempt
- Secures cross-chain token movements

### 7. **Token Standard Compliance Monitoring**
Ensures that contracts claiming to be ERC-20 tokens are only called with standard ERC-20 functions.

**Example Scenario:**
- New token deployed claims ERC-20 compatibility
- External contract calls token with custom selector
- Trap detects non-compliance with ERC-20 standard
- Alerts users to potential non-standard behavior

### 8. **MEV Bot Protection**
Identifies when MEV bots or other automated systems attempt to call tokens with unusual function selectors.

**Example Scenario:**
- MEV bot tries to exploit token with custom selector
- Trap catches the non-standard function call
- Prevents MEV exploitation through unusual contract interactions

### 9. **Flash Loan Attack Prevention**
Monitors flash loan transactions to ensure they only use standard token functions and don't attempt to exploit through invalid selectors.

**Example Scenario:**
- Flash loan transaction includes call with selector `0xffffffff`
- Trap detects invalid selector in loan execution
- Prevents potential flash loan exploit through fallback functions

### 10. **Governance Attack Detection**
Identifies attempts to manipulate governance tokens through non-standard function calls that might bypass normal voting mechanisms.

**Example Scenario:**
- Attacker attempts to call governance token with selector `0x11111111`
- Trap detects non-standard call to governance contract
- Prevents potential governance bypass through invalid functions

## Integration

```solidity
// Deploy the trap
InvalidFunctionSelectorTrap trap = new InvalidFunctionSelectorTrap();

// The trap can be integrated with Drosera's monitoring system
// to automatically detect and respond to suspicious function calls
```

## Security Considerations

- The trap focuses on ERC-20 function selectors but can be extended for other token standards
- False positives may occur with legitimate custom token functions
- Regular updates may be needed to include new standard function selectors
- Should be used as part of a comprehensive security monitoring system