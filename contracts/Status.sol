// Minimal status helper contract for DX improvements
// Provides a tiny, deterministic read-only endpoint that can be deployed and queried in isolation.
// This helps teams verify deployment setup and contract accessibility without touching core logic.

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Status {
    function version() external pure returns (string memory) {
        return "0.1.0";
    }
}
