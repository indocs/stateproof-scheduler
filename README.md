# stateproof-scheduler

A low-latency on-chain task scheduler that ensures deterministic execution with verifiable timing guarantees under network churn.

## Outline
- Core contract: StateproofScheduler.sol
- Tests: test/StateproofScheduler.test.ts
- Hardhat config: hardhat.config.ts
- Deployment: scripts/deploy.ts
- Tooling: package.json, tsconfig.json, and minimal supporting files

## Quickstart
1. Install dependencies
2. Copy .env.example to .env and configure RPC URLs and private keys
3. Install and compile
4. Run tests
5. Deploy to a network

## Deployment
- Use the provided deploy script and Hardhat network config
- Verify on Etherscan or compatible explorer if you provide API keys

