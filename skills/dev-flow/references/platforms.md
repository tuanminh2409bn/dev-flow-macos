# Polyglot, Shell/CI, and Cross-Platform Discovery

Use for unlisted languages, polyglot repositories crossing stack boundaries, Shell/Docker/CI changes, or OS-sensitive target verification.

## Resolve the execution contract

Identify the affected workspace, runtime/compiler version pins, wrapper scripts, and CI matrix before choosing commands. Lockfiles, version managers (`.nvmrc`, `.node-version`, `.python-version`, `.tool-versions`, `mise.toml`, `rust-toolchain.toml`, `global.json`, `.fvmrc`), and repository wrappers (`./gradlew`, `./mvnw`, `bundle exec`, `uv run`) take precedence over globally installed binaries.

Read build scripts, `Makefile` targets, and task definitions before executing unfamiliar commands: a target named `test`, `check`, or `build` may mutate data, build containers, download toolchains, or publish artifacts. Missing tooling or SDKs are verification constraints, not permission to install or upgrade system packages.

## Shell scripts, containers, and CI workflows

- **Shell (`*.sh`, `zsh`, `bash`):** Preserve target shell compatibility (`#!/usr/bin/env bash` versus POSIX `sh`). Use `set -euo pipefail` where appropriate, quote variable expansions (`"$var"`), guard against empty paths before `rm`/`mv`, prefer temporary staging + atomic `mv`, and test against paths containing spaces. Verify syntax with `bash -n` / `sh -n` and `shellcheck` when available.
- **Containers (`Dockerfile`, `compose*.yaml`):** Keep base image tags explicit, preserve multi-stage build boundaries and non-root runtime users, never bake secrets or `.env` files into layers, and keep `.dockerignore` aligned with build context needs.
- **CI/CD (`.github/workflows/`, GitLab CI, etc.):** Preserve pinned action/image versions, minimal token permissions, matrix coverage, and required quality gates; never weaken or skip failing CI steps to force a green pipeline.

## Backend on Apple Silicon and Linux

- Confirm host and target architectures independently. On a Mac mini M4 check native arm64 tooling, image manifests, native modules and the Linux CI target. Prefer a supported native image locally. Use amd64 emulation only when required and available. Report which architecture actually ran.
- Follow repository Docker Compose profiles and environment conventions. Check resolved service targets without printing secrets. Separate local and test resources from staging and production. Avoid destructive volume resets or shared database writes.
- For packaging changes validate the affected image or entrypoint. Exercise readiness and a real service path locally. On shutdown check that new work stops, in-flight work finishes or is recoverable, and pools and listeners close within the shutdown deadline.
- For pipeline or release work check CI parity, configuration compatibility and the rollback or forward-recovery plan. Keep deployment and production changes within explicit authorization.

## Trace cross-stack boundaries narrowly

In monorepos or polyglot systems (e.g., Flutter + Swift/Kotlin/Rust FFI, React/Next.js + Go/Python/.NET API, or microservice meshes), start with the changed producer, the contract boundary (REST/OpenAPI, GraphQL, Protobuf/gRPC, IPC/MethodChannel, FFI header), and direct consumers. Trace downstream reports, queues, caches and older clients where impact can propagate. Preserve serialization formats, field nullability, error codes, timeouts, retries, cancellation, and idempotency across the boundary.

## Verify affected targets honestly

Map the customer targets to evidence for the actual build. Include relevant OS and CPU, browser or runtime, device model, service versions, hardware and upgrade source. Reproduce affected differences such as filesystem case, locale, time zone, permissions, intermittent networks or peripheral disconnects. Distinguish a simulator or stub from a physical device. See [Release readiness](release-readiness.md) for handoff.

Select checks from actual supported targets and changed behavior. A platform-neutral unit test cannot prove an OS or device integration works.

- **Filesystem and processes:** Verify path separators, case sensitivity (macOS APFS is often case-insensitive while Linux is case-sensitive), file permissions, line endings, executable lookup, signal handling, and exit codes.
- **Native, mobile, and desktop:** Verify lifecycle, main-thread vs. background execution, resource cleanup, permissions, entitlements, CPU architecture (`arm64` vs. `x86_64`), and minimum OS version.
- **Web and browser:** Verify SSR vs. client runtime APIs, accessibility, navigation, hydration, and responsive behavior.
- **Services, CLI, and libraries:** Verify entry points, configuration parsing, packaging/linking, and public exports.

Report each required target as **verified**, **failed**, or **unavailable** with the exact command and reason. Use available local checks when a target requires another OS or SDK; never infer Windows, Linux, or physical-device success from a macOS host or simulator check.
