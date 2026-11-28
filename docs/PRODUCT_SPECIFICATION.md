# DeskDroid Product Specification

Version: 1.0  
Status: Architecture baseline  
Target platform: Windows 11 first

## 1. Product vision

DeskDroid is an independent virtual Android smartphone presented as a native-feeling desktop phone interface. Users should be able to interact with Android applications from their computer without routinely handling a physical smartphone.

The physical phone is optional. In connected mode it provides cellular connectivity and explicitly authorised message/notification forwarding; it does not host the virtual Android OS.

## 2. Operating modes

### 2.1 Standalone mode — primary

- Android runs in a virtual machine on the Windows computer.
- DeskDroid provides a phone-shaped desktop window and launcher experience.
- Android apps execute inside the virtual Android environment.
- Virtual device storage and app data persist across restarts.
- The mode works without a physical phone or SIM.

### 2.2 Connected mode — optional

- A separately installed Android companion app pairs with DeskDroid.
- Users explicitly choose which notifications or message-related information can be forwarded.
- Initial implementation should prefer notification forwarding.
- Direct SMS access is subject to Android permissions, default-SMS-handler rules, Google Play policies, OEM behavior, and applicable law.
- No silent extraction, cloud upload, or server-side storage of OTPs.
- Cellular calls and SIM-level functions are not assumed to be available inside the virtual Android device.

## 3. Core user experience

On launch, DeskDroid opens a desktop application containing a portrait phone viewport. The user can open the Android home screen, app drawer, settings, notifications, quick settings, and installed applications. Keyboard and mouse input are forwarded to the virtual Android device.

The desktop shell must not fake Android screens. It hosts and presents the actual Android guest OS.

## 4. M0 acceptance criteria — Android Boot Proof

| ID | Requirement | Acceptance evidence |
|---|---|---|
| M0-01 | Independent Android guest boots | Screenshot and boot log |
| M0-02 | Desktop presentation | Android visible in managed desktop window |
| M0-03 | Mouse input | Tap, scroll and drag verified |
| M0-04 | Keyboard input | Text input verified |
| M0-05 | APK installation | Test APK installs and launches |
| M0-06 | Persistence | App/data survive clean VM restart |
| M0-07 | Resource baseline | RAM, CPU, disk and startup time recorded |
| M0-08 | Reproducibility | Setup documented and repeatable |

M0 is complete only when tests are run on a real Windows 11 machine and evidence is recorded. A plan or a repository scaffold is not proof of a bootable image.

## 5. Proposed technical direction

### Prototype

Evaluate the official Android Emulator / Android Virtual Device (AVD) on Windows to validate independent Android execution. Validate hardware acceleration, guest image compatibility, input, storage persistence, and resource usage.

### Product runtime research

Investigate a custom AOSP-derived x86_64 runtime and virtualisation layer for commercial distribution. Evaluate maintenance burden, hardware support, security updates, licensing, graphics acceleration, compatibility testing, and installer/update requirements.

### Windows shell

The Windows shell is a separate product component. Candidate implementation: C#/.NET with WPF or WinUI after a small technical spike. It should manage runtime lifecycle, window sizing, user settings, logs, and future licence activation.

### Connected-mode bridge

A future Android companion app may use supported Android notification APIs and a secure local transport. SMS handling must be permission-led and policy-compliant. Do not implement accessibility-service scraping or attempt to bypass Android security restrictions.

## 6. Non-goals for M0

- No SMS/OTP bridge.
- No Google Play certification or GMS bundling.
- No commercial installer.
- No subscriptions, accounts, or cloud services.
- No promise that banking, DRM, integrity-protected, telephony-dependent, or hardware-dependent apps work in a VM.
- No custom Android launcher required until the Android boot proof succeeds.

## 7. Security and privacy

- Keep VM images and user data local by default.
- Never upload SMS or OTP content.
- Protect local pairing and debugging credentials.
- Require explicit consent for device connectivity.
- Use signed installers and updates before public distribution.
- Maintain third-party notices and licence inventory.

## 8. Commercial and licensing gates

Before distributing a runtime, review all included components and their licences. AOSP does not include Google Mobile Services or Google Play licensing. Android compatibility and app availability must be described accurately. Do not redistribute proprietary emulator components or third-party OS images without appropriate rights.

## 9. Known compatibility limitations

Some apps detect or refuse emulators, require physical hardware or telephony, use hardware-backed key attestation, or block screen capture. DeskDroid must disclose these limitations and maintain a tested compatibility matrix.

## 10. Release gates

- M0: Independent Android boot proof.
- M1: Stable runtime lifecycle and desktop shell prototype.
- M2: Persistent user profile, app installation UX, input and file exchange.
- M3: Optional companion bridge prototype.
- M4: Security, licensing and compatibility review.
- M5: Private beta and commercial distribution readiness.
