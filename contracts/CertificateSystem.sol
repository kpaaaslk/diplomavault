// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ZamaEthereumConfig} from "@fhevm/solidity/config/ZamaConfig.sol";
import {euint32} from "@fhevm/solidity/lib/FHE.sol";

// certificate system with encrypted credentials
contract CertificateSystem is ZamaEthereumConfig {
    struct Certificate {
        address recipient;
        string institution;
        string degree;
        euint32 gpa;        // encrypted GPA
        uint256 issuedAt;
        bool verified;
    }
    
    mapping(address => Certificate[]) public certificates;
    mapping(address => mapping(string => bool)) public verifications;  // recipient => institution => verified
    
    event CertificateIssued(address indexed recipient, string institution);
    event CertificateVerified(address indexed recipient, string institution);
    
    function issueCertificate(
        address recipient,
        string memory institution,
        string memory degree,
        euint32 encryptedGPA
    ) external {
        certificates[recipient].push(Certificate({
            recipient: recipient,
            institution: institution,
            degree: degree,
            gpa: encryptedGPA,
            issuedAt: block.timestamp,
            verified: false
        }));
        
        emit CertificateIssued(recipient, institution);
    }
    
    function verifyCertificate(
        address recipient,
        string memory institution
    ) external {
        verifications[recipient][institution] = true;
        emit CertificateVerified(recipient, institution);
    }
    
    function getCertificateCount(address recipient) external view returns (uint256) {
        return certificates[recipient].length;
    }
}

