import { ethers } from "hardhat";

async function main() {
  try {
    const [signer] = await ethers.getSigners();
    const address = await signer.getAddress();
    const chainId = await signer.getChainId();
    console.log("Healthcheck OK");
    console.log("Signer:", address);
    console.log("ChainId:", chainId);
    process.exit(0);
  } catch (err) {
    console.error("Healthcheck failed:", err);
    process.exit(1);
  }
}

main();
