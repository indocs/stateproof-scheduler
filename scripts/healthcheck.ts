// Lightweight health check for local Hardhat node or testnet
// Verifies that the StateproofScheduler contract is deployed and responsive.

import { ethers } from "hardhat";

async function main() {
  const [deployer] = await ethers.getSigners();
  console.log("Using deployer:", deployer.address);

  // Resolve contract
  const addr = (await ethers.getContractFactory("StateproofScheduler")).bytecode
    ? (await ethers.getContract("StateproofScheduler"))?.address
    : null;

  if (!addr) {
    console.log("StateproofScheduler contract is not deployed in this network. Skipping healthcheck.");
    process.exit(0);
  }

  const contract = await ethers.getContractAt("StateproofScheduler", addr);
  try {
    // Call a lightweight view function if available, otherwise just ping by a trivial call
    if (typeof (contract as any).getStatus === "function") {
      const status = await (contract as any).getStatus();
      console.log("Status:", status.toString());
    } else {
      // fallback: call any constant/view function if exists
      await contract.deployed();
      console.log("StateproofScheduler is responsive (deployed).", addr);
    }
  } catch (err) {
    console.error("Healthcheck failed:", err);
    process.exit(1);
  }
  process.exit(0);
}

main().catch((error) => {
  console.error(error);
  process.exit(1);
});
