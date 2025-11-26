# ConfidentialLease

Commercial lease platform with encrypted conditions and payments. Contracts processed privately.

## Description

ConfidentialLease enables commercial leasing where lease terms and payments remain encrypted.

## Features

- Encrypted commercial property listings
- Private condition negotiations
- Confidential contract processing
- Encrypted lease payments
- Private term management
- Public decryption for signing

## Installation

```bash
npm install
```

## Usage

```bash
npm run compile
npm run deploy
```

## Structure

```
ConfidentialLease/
├── lease/
│   ├── CommercialLease.sol
│   ├── LeaseNegotiation.sol
│   └── ContractManager.sol
├── deploy/
├── test/
└── app/
```

## Contracts

- **CommercialLease** - Main lease platform
- **LeaseNegotiation** - Encrypted negotiations
- **ContractManager** - Contract management

## Tech

- Zama FHEVM v0.9
- Hardhat
- React

MIT


