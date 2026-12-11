#!/usr/bin/env -S just --justfile
# SPDX-FileCopyrightText: 2026 KIM Hyunjae
# SPDX-License-Identifier: AGPL-3.0-or-later

set unstable
set lazy

_:
    @just --list

# Format the whole tree with the formatters declared in treefmt.toml.
[group('ci')]
format:
    treefmt

# Run every checker the dev shell installs, both hook stages, and the type check.
[group('ci')]
lint: typecheck
    prek validate-config prek.toml
    prek run --all-files
    prek run --all-files --hook-stage manual

[group('ci')]
typecheck:
    bun run --filter '*' typecheck

[group('ci')]
build:
    bun run --filter '*' build

# What a pull request must pass.
[group('ci')]
ci: lint build
