import { expect } from 'chai';
import { ethers } from 'hardhat';

describe('StateproofScheduler - pause control', function () {
  it('admin can pause and query paused state', async function () {
    const [admin, nonAdmin] = await ethers.getSigners();

    const Scheduler = await ethers.getContractFactory('StateproofScheduler');
    const scheduler = await Scheduler.deploy();
    await scheduler.deployed();

    // initial state should be not paused
    expect(await scheduler.isPaused()).to.equal(false);

    // Admin pauses the contract
    await scheduler.connect(admin).setPaused(true);
    expect(await scheduler.isPaused()).to.equal(true);

    // Admin unpauses the contract
    await scheduler.connect(admin).setPaused(false);
    expect(await scheduler.isPaused()).to.equal(false);
  });

  it('non-admin cannot pause the contract', async function () {
    const [admin, nonAdmin] = await ethers.getSigners();

    const Scheduler = await ethers.getContractFactory('StateproofScheduler');
    const scheduler = await Scheduler.deploy();
    await scheduler.deployed();

    // Ensure non-admin cannot pause
    await expect(scheduler.connect(nonAdmin).setPaused(true)).to.be.reverted();

    // Admin still can pause
    await scheduler.connect(admin).setPaused(true);
    expect(await scheduler.isPaused()).to.equal(true);
  });
});
