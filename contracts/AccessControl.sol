// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * Minimal Ownable-like access control to be reused by existing contracts.
 * Provides basic ownership management and a single modifier for restricted access.
 */
abstract contract AccessControl {
    address private _owner;

    event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);

    constructor() {
        _transferOwnership(msg.sender);
    }

    modifier onlyOwner() {
        require(owner() == msg.sender, "AccessControl: caller is not the owner");
        _;
    }

    function owner() public view virtual returns (address) {
        return _owner;
    }

    function _transferOwnership(address newOwner) internal {
        require(newOwner != address(0), "AccessControl: new owner is the zero address");
        address oldOwner = _owner;
        _owner = newOwner;
        emit OwnershipTransferred(oldOwner, newOwner);
    }

    function transferOwnership(address newOwner) public virtual onlyOwner {
        _transferOwnership(newOwner);
    }
}
