# M0 Hardware Audit

Complete this before choosing the VM engine or declaring the laptop supported.

## Host information

- OS edition/build:
- CPU model:
- Physical cores / logical processors:
- Firmware virtualisation enabled:
- SLAT support:
- Total RAM:
- Available RAM at idle:
- GPU model and driver:
- System drive type:
- Free disk space:
- Hyper-V / Windows Hypervisor Platform status:
- WSL2 status:

## M0 feasibility checks

- [ ] Hardware virtualisation enabled in firmware.
- [ ] Windows hypervisor/accelerator compatibility checked.
- [ ] Android SDK / emulator installation completed.
- [ ] AVD image downloaded.
- [ ] AVD boots successfully.
- [ ] Keyboard and mouse input work.
- [ ] APK install and launch work.
- [ ] User data persists after restart.
- [ ] Host RAM/CPU/storage measurements recorded.
- [ ] Reproducible setup documented.

## Performance record

| Metric | Result |
|---|---|
| Cold boot time | |
| Idle guest RAM | |
| Peak guest RAM | |
| Idle CPU | |
| APK install time | |
| App launch time | |
| Free disk before/after | |

## Decision

- [ ] Continue AVD feasibility prototype.
- [ ] Evaluate a different virtualisation route.
- [ ] Upgrade development hardware before proceeding.

Do not infer production minimum requirements from a single 8 GB laptop test.
