// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./AccessControl.sol";

// A small extension to allow admin-controlled pausing of the scheduler for safety
contract StateproofScheduler is AccessControl {
    bool private paused;

    event PausedStateChanged(bool paused);

    constructor() {
        // Grant the deployer the default admin role
        _setupRole(DEFAULT_ADMIN_ROLE, msg.sender);
        paused = false;
    }

    // Public helper to inspect paused state
    function isPaused() external view returns (bool) {
        return paused;
    }

    // Admins can toggle the paused state
    function setPaused(bool _paused) external onlyRole(DEFAULT_ADMIN_ROLE) {
        paused = _paused;
        emit PausedStateChanged(_paused);
    }

    // Example placeholder for where the main scheduler logic would check paused()
    // (This keeps the patch minimal and non-breaking for existing logic.)
    modifier whenNotPaused() {
        require(!paused, "StateproofScheduler: paused");
        _;
    }

    // Example wrapped function to show integration point with existing logic
    // function scheduleJob(...) external whenNotPaused { ... }
}
