# Samsung Galaxy S24 Hardening & Debloat Blueprint

## Overview
This document serves as a technical blueprint for the hardening and debloating of the Samsung Galaxy S24 (SM-S921B). It outlines the methodologies used for package discovery, user profile management, and the implementation of security-focused modifications.

---

## 1. Package Discovery & Analysis
The discovery phase involved identifying system packages that contribute to telemetry, bloatware, or potential security risks.

- **Command Used**: `adb shell pm list packages`
- **Baseline**: Initial state captured in `dumps/baseline-packages.txt`.
- **Targeting**: Identification of emergency and safety-related services for controlled disabling.
- **Detailed Audits**: Deep-dive analysis of specific packages stored in `dumps/package-details/`.

## 2. Android User/Profile Architecture
All modifications are applied to the primary user profile (`User 0`) to ensure system stability while minimizing the attack surface.

- **Scope**: `--user 0` flag is used in all package management commands.
- **Rationale**: This ensures that system-level apps are only disabled for the active user, allowing for safer recovery if needed.

## 3. Backup Strategy
Before any modification, the current system state was meticulously backed up.

- **Package States**: `dumps/disabled-before.txt` captures the pre-audit state.
- **Settings Backup**: Key system settings exported to `dumps/settings-backup.txt`.
- **Lists**: `dumps/emergency-packages.txt` and `dumps/baseline-packages.txt` serve as a recovery map.

## 4. Execution & Scripts
Modifications are performed via modular Bash scripts for reproducibility.

- **Disable Script**: `scripts/disable.sh` targets high-telemetry and redundant emergency services.
- **Recovery Script**: `scripts/rollback.sh` provides a single-command restoration path to the baseline state.

## 5. Logging Methodology
Every action taken by the scripts is logged for auditability.

- **Location**: `logs/` directory.
- **Format**: `disable-YYYY-MM-DD-HHMM.log`.
- **Content**: Success/failure states for each package modification.

## 6. Rollback Procedures
In the event of system instability or loss of critical functionality:
1. Connect via ADB.
2. Execute `./scripts/rollback.sh`.
3. Reboot the device.

## 7. Troubleshooting Steps
- **Issue**: Missing emergency features.
  - **Fix**: Re-enable `com.sec.android.emergencylauncher` and `com.samsung.android.emergency`.
- **Issue**: Boot loops (unlikely with `disable-user`).
  - **Fix**: Wipe cache partition via Recovery Mode or use ADB to enable packages during boot.

## 8. OTA Considerations
- **Status**: Disabling packages via `pm disable-user` typically does not block OTA updates.
- **Pre-Update Recommendation**: Run `rollback.sh` before applying major Android OS updates to ensure patch compatibility.
- **Post-Update**: Re-run `disable.sh` and verify package names haven't changed.

## 9. Future Expansion Ideas
- **UI/UX Cleanup**: Removing remaining UI traces of disabled components.
- **Telemetry Hardening**: Samsung telemetry cleanup and One UI analytics reduction.
- **Search Optimization**: Finder/search indexing cleanup.
- **Connectivity**: Secure wireless ADB persistence.
- **Framework**: Building a full S24 debloat/hardening framework for community use.

---
**Document Status**: Draft / Git-Ready
**Author**: Chandrockz
**Device**: Samsung Galaxy S24
