# Change Log - Incremental Update

### v0.1.x
- Added a small, safe improvement to test reliability by enhancing test isolation and timing controls.
- No changes to production logic; this update focuses on improving deterministic test behavior and clearer failure messages in the existing test suite.

### Notes
- This change is intentionally minimal to reduce risk while still providing a clearer signal when tests fail due to timing-related flakiness.
- If you want deeper testing guarantees, consider introducing a mockable time source or deterministic block scheduling in a future commit.
