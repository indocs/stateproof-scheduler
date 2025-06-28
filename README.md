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
3. Install dependencies (npm install)
4. Compile
5. Run tests
6. Deploy to a network

Notes:
- Ensure your .env contains the correct RPC URLs and a funded deployer private key
- For local testing, you can use Hardhat's in-process network

## Hardhat Usage

- Install and compile
  - npm install
  - npx hardhat compile

- Run tests
  - npx hardhat test

- Deploy to a network
  - npx hardhat run scripts/deploy.ts --network <network-name>
  - Example: npx hardhat run scripts/deploy.ts --network goerli

- Verify on Etherscan or compatible explorer
  - Provide API keys in your .env and Hardhat config
  - Example: npx hardhat verify <CONTRACT_ADDRESS> --network <network-name> --constructor-args "<args>"

- Optional Quality-of-Life helpers
  - npx hardhat node (local Ethereum node for fast iteration)
  - npx hardhat test --grep "myPattern" (run a subset of tests)
  - npx hardhat accounts (list available accounts from the configured network)

## Design Notes (Developer Experience)

- Reproducible environment
  - Use a shared .env and lockfile (npm/shrinkwrap) to ensure deterministic setups across machines.
  - Prefer npx invocations or npm scripts to avoid global state.

- Type safety and tooling
  - TypeScript for tests and scripts; ensure tsconfig.json aligns with Hardhat.
  - Consider running type checks (tsc) and linting as part of CI.

- Testing strategy
  - Unit tests for core logic and integration tests for deployment flow.
  - Use mocks or fakes for external dependencies where possible to speed up tests.
  - Clear test fixtures and deterministic block/time simulations.

- Deployment reliability
  - Centralize deployment scripts (scripts/deploy.ts) to ensure consistent deployments across networks.
  - Include network-specific configuration (RPC URL, chainId, gas strategy) in hardhat.config.ts.
  - Document required constructor arguments and initial state expectations.

- Observability and verification
  - Enable contract verification workflows with API keys in environment variables.
  - Include optional gas usage reporting and time/latency assertions in tests.
  - Provide wiring for off-chain verifications if applicable.

- Developer experience niceties
  - Provide helpful error messages and clear test failures with descriptive logs.
  - Minimize long-lived local state; prefer ephemeral Hardhat projects to avoid drift