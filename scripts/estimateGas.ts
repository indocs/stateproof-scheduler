import { ethers } from "hardhat";

// Estimate gas for a given contract function call without executing a transaction.
// Usage example (in a Hardhat environment):
// const gas = await estimateGasForFunction(contractAddress, abi, "transfer", [to, amount]);
export async function estimateGasForFunction(
  contractAddress: string,
  abi: any,
  functionName: string,
  args: any[]
): Promise<string> {
  const provider = ethers.provider;
  const contract = new ethers.Contract(contractAddress, abi, provider);

  // @ts-ignore - estimateGas has dynamic keys corresponding to function names
  const gasEstimate = await contract.estimateGas[functionName](...args);
  return gasEstimate.toString();
}

export default estimateGasForFunction;
