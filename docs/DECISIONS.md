# Architecture Decision Records

## ADR-001: Independent Android runtime is the primary product

Status: Accepted

DeskDroid's primary mode runs Android independently on the Windows host in a virtual machine. Phone mirroring is not the product foundation.

Reason: The desired experience is desktop-first and should not depend on the physical phone's OS version, screen, processor, or continuous mirroring session.

Consequence: M0 must prove an independent Android guest boots and is usable before investing in the full desktop shell.

## ADR-002: Physical phone is an optional connectivity gateway

Status: Accepted

A physical Android phone may optionally forward explicitly authorised notifications and message information. It does not provide the virtual Android environment.

Reason: SIM/network reception remains on the physical device. A virtual machine cannot automatically inherit a physical SIM.

Consequence: Connected mode needs a separately designed Android companion app, secure local transport, Android permission review, and policy review. Initial implementation prefers notification forwarding.

## ADR-003: Use AVD for feasibility, investigate AOSP for product runtime

Status: Accepted for M0; commercial decision pending

Use official Android Emulator / AVD as the first reproducible feasibility route. Investigate an AOSP-derived runtime for the commercial product.

Reason: AVD provides a practical way to test independent Android boot and interaction before committing to a substantial custom OS build.

Consequence: Do not assume AVD is suitable for redistribution. Review component licences and Google's separate GMS/Play requirements before any commercial packaging.

## ADR-004: Windows 11 is the first desktop platform

Status: Accepted

Windows 11 is the first target. Other host operating systems are out of scope until the Windows product is validated.

## ADR-005: Local-first privacy

Status: Accepted

The core phone runtime works locally. SMS and OTP content must not be uploaded to DeskDroid cloud services. Any companion relay must require explicit user consent and secure pairing.
