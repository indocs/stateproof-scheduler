import { ethers } from "hardhat";

async function main() {
  const [deployer] = await ethers.getSigners();
  console.log("Deployer address:", deployer?.address ?? "unknown");

  // Optional: Attempt to read a known deployed contract address from env if available
  const contractAddress = process.env.SSP_CONTRACT_ADDRESS;
  if (contractAddress) {
    try {
      const abi = [
        "function owner() view returns (address)",
      ];
      const contract = new ethers.Contract(contractAddress, abi, deployer);
      const owner = await contract.owner();
      console.log("Contract owner:", owner);
    } catch (e) {
      console.log("Could not read owner() from contract at", contractAddress, (e as Error).message);
    }
  } else {
    console.log("No contract address provided via SSP_CONTRACT_ADDRESS, skipping contract read.");
  }
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
