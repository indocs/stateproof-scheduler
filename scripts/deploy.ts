import { ethers } from 'hardhat';

async function main() {
  const [deployer] = await ethers.getSigners();
  console.log('Deploying to address:', deployer.address);
  const ContractFactory = await ethers.getContractFactory('StateproofScheduler');
  const instance = await ContractFactory.deploy();
  await instance.deployed();
  console.log('StateproofScheduler deployed at:', instance.address);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
