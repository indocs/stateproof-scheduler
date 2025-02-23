CHANGELOG (SMALL INCREMENTAL TEST DOCUMENTATION)

This patch adds a lightweight changelog entry to document upcoming test-related enhancements for the Stateproof Scheduler project. The goal is to keep track of expectations around access control strengthening and test reliability improvements without modifying core contract logic.

What to expect in future PRs:
- Strengthened admin-only function guards in StateproofScheduler.sol
- Additional unit tests ensuring only authorized roles can perform privileged actions
- Minor test harness improvements to increase reliability across environments

Notes:
- No behavioral changes are introduced in this patch; it serves as a placeholder to ensure traceability for subsequent changes.
- This file is safe to merge and does not affect the runtime or compilation of the existing contracts.
