// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// A tiny utility library providing gas-friendly helpers.
// This is intentionally lightweight and unused by default, but
// can be imported by other contracts to gain small gas optimizations
// without altering existing logic.
library GasUtils {
    // Safe division with explicit zero-check to avoid revert risk in hot paths.
    function safeDiv(uint256 a, uint256 b) internal pure returns (uint256) {
        require(b > 0, "GasUtils: division by zero");
        return a / b;
    }

    // Simple gas-proxy multiplier for estimation in internal computations.
    // Note: This is not a precise gas estimator, but a lightweight helper
    // to keep related calculations local and avoid extra storage reads.
    function gasEstimate(uint256 base) internal pure returns (uint256) {
        // Heuristic: a small constant multiplier to reflect additional ops.
        return base * 3;
    }
}
