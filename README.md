# DeskDroid

**An independent Android virtual smartphone for Windows, with optional physical-phone connectivity.**

DeskDroid is intended to provide a phone-shaped desktop experience powered by an independently running Android virtual machine. A connected physical Android phone is optional and acts as a permission-based SMS/notification gateway; it is not the Android runtime.

## Product modes

- **Standalone mode (primary):** Android runs independently in a virtual machine on the Windows PC.
- **Connected mode (optional):** A companion app on a physical Android phone can relay explicitly authorised notifications and, where platform and distribution rules permit, SMS information to DeskDroid over a secure local connection.

## Current milestone: M0 — Android Boot Proof

M0 is a feasibility milestone, not a commercial release. It must demonstrate:

1. An independent Android virtual machine boots on a supported Windows 11 host.
2. The Android UI is visible in a DeskDroid-managed desktop window.
3. Mouse and keyboard input work.
4. A compatible APK can be installed and launched.
5. App installation and user data persist across VM restart.
6. Host resource usage and performance are recorded.

## Architecture decision

The initial prototype will evaluate the official Android Emulator / AVD as the quickest reproducible boot path. In parallel, the project will investigate a custom AOSP x86_64-based runtime for a future commercial product. The prototype must not assume that an emulator image can be redistributed commercially or that Google Play / Google Mobile Services are included.

The Windows shell and Android runtime are separate components. Do not make scrcpy or phone mirroring the core runtime.

## Hardware guidance

The first developer machine has Windows 11 and 8 GB RAM. This is a constrained feasibility environment. Record actual host specs and measured resource usage before setting product minimum requirements. A production-grade experience may require a higher RAM baseline.

## Repository layout

- `docs/` — product and technical specifications
- `desktop/` — Windows desktop shell (future implementation)
- `android-runtime/` — AVD/AOSP runtime experiments and scripts
- `phone-bridge/` — optional Android companion bridge (future implementation)
- `website/` — commercial website (future implementation)
- `tests/` — automated validation
- `scripts/` — developer utilities

## Security principles

- No silent SMS or OTP collection.
- No OTP content uploaded to DeskDroid servers.
- No remote control without explicit user authorisation.
- Connected-mode traffic should be local-first and encrypted.
- Keep Android debugging and pairing credentials local.
- Clearly document compatibility limits, including apps that reject virtual devices or block screen capture.

## Status

Architecture approved. M0 hardware audit and Android boot feasibility are next. No bootable DeskDroid image or working desktop application is claimed yet.
