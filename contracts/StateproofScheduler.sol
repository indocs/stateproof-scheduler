// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * StateproofScheduler
 * A minimal on-chain scheduler with deterministic timing guarantees.
 * - Admins can schedule tasks to be executed in the future
 * - Admins can execute tasks once their target time has arrived
 * - Simple access control with owner + admin roles
 * - Emits events for visibility and verifiability
 */

contract StateproofScheduler {
    // --- basic ownership / access control ---
    address public owner;
    mapping(address => bool) public admins;

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    modifier onlyAdmin() {
        require(isAdmin(msg.sender), "Not admin");
        _;
    }

    function isAdmin(address who) public view returns (bool) {
        return who == owner || admins[who];
    }

    function setAdmin(address who, bool enabled) external onlyOwner {
        admins[who] = enabled;
        emit AdminUpdated(who, enabled);
    }

    // --- task storage ---
    struct Task {
        uint256 executeAt;
        address target;
        bytes data;
        bool executed;
    }

    mapping(bytes32 => Task) public tasks;

    event AdminUpdated(address indexed admin, bool enabled);
    event TaskScheduled(bytes32 indexed id, uint256 executeAt, address indexed target);
    event TaskExecuted(bytes32 indexed id, address indexed target);

    constructor() {
        owner = msg.sender;
        // Deployer is admin by default
        admins[msg.sender] = true;
        emit AdminUpdated(msg.sender, true);
    }

    // --- core actions ---
    function scheduleTask(uint256 executeAt, address target, bytes calldata data) external onlyAdmin returns (bytes32 id) {
        require(executeAt > block.timestamp, "executeAt in past");
        id = keccak256(abi.encodePacked(msg.sender, executeAt, target, data, block.number, block.timestamp));
        Task storage t = tasks[id];
        // initialize only if not set
        t.executeAt = executeAt;
        t.target = target;
        t.data = data;
        t.executed = false;
        emit TaskScheduled(id, executeAt, target);
    }

    function executeTask(bytes32 id) external onlyAdmin {
        Task storage t = tasks[id];
        require(t.target != address(0), "Task not found");
        require(!t.executed, "Task already executed");
        require(block.timestamp >= t.executeAt, "Not ready to execute");
        (bool ok, ) = t.target.call(t.data);
        require(ok, "Task execution failed");
        t.executed = true;
        emit TaskExecuted(id, t.target);
    }
}
