# Licensing and Distribution Review

This is a review checklist, not legal advice.

Before shipping DeskDroid or bundling any runtime component:

- [ ] Inventory every Android image, SDK tool, emulator component, library, binary, and installer dependency.
- [ ] Record exact versions, upstream sources, and licence texts.
- [ ] Confirm redistribution and commercial-use rights for each component.
- [ ] Review Android SDK and emulator terms separately.
- [ ] Confirm whether a custom AOSP image is required and which notices/source obligations apply.
- [ ] Do not imply Google Play or Google Mobile Services are included in AOSP.
- [ ] Obtain required Google licences before any GMS/Play distribution.
- [ ] Review Android Compatibility Definition Document and CTS requirements before making compatibility claims.
- [ ] Review third-party app distribution and trademark requirements.
- [ ] Generate and ship third-party notices.
- [ ] Obtain professional legal review before commercial release.

Never bundle proprietary emulator images, Google Play components, or third-party operating-system images without explicit redistribution rights.
