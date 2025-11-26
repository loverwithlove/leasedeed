// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ZamaEthereumConfig} from "@fhevm/solidity/config/ZamaConfig.sol";
import {FHE} from "@fhevm/solidity/lib/FHE.sol";
import {euint64} from "@fhevm/solidity/lib/FHE.sol";

contract CommercialLease is ZamaEthereumConfig {
    using FHE for euint64;
    struct Lease {
        address landlord;
        address tenant;
        bytes32 propertyHash;
        euint64 monthlyRent;
        uint256 startDate;
        uint256 endDate;
        bool active;
    }

    mapping(uint256 => Lease) public leases;
    uint256 public leaseCounter;

    event LeaseCreated(uint256 indexed leaseId, address indexed landlord, address indexed tenant);
    event PaymentProcessed(uint256 indexed leaseId);
    event LeaseTerminated(uint256 indexed leaseId);

    function createLease(
        address tenant,
        bytes32 propertyHash,
        euint64 encryptedMonthlyRent,
        uint256 duration
    ) external returns (uint256 leaseId) {
        leaseId = leaseCounter++;
        leases[leaseId] = Lease({
            landlord: msg.sender,
            tenant: tenant,
            propertyHash: propertyHash,
            monthlyRent: encryptedMonthlyRent,
            startDate: block.timestamp,
            endDate: block.timestamp + duration,
            active: true
        });
        emit LeaseCreated(leaseId, msg.sender, tenant);
    }

    function processPayment(uint256 leaseId) external {
        Lease storage lease = leases[leaseId];
        require(lease.tenant == msg.sender, "Not tenant");
        require(lease.active, "Lease not active");
        emit PaymentProcessed(leaseId);
    }

    function terminateLease(uint256 leaseId) external {
        Lease storage lease = leases[leaseId];
        require(lease.landlord == msg.sender || lease.tenant == msg.sender, "Not party");
        lease.active = false;
        emit LeaseTerminated(leaseId);
    }
}

