# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

`aictl` is a command-line tool for managing, running and interfacing with local LLMs. It is not a library: people run its executables, and nothing is expected to import the package. There is no public Python API to preserve.

The design follows Docker's daemon and client:

- `aid` (AI daemon) is the central orchestrator, meant to run as a systemd service. For now it only prints its version and waits for SIGTERM or SIGINT.
- `aictl` is the command-line client that will connect to `aid`. For now it is a placeholder.

## Commands

The project is managed with uv.

```sh
uv run aictl          # run the client from the working tree
uv run aid            # run the daemon in the foreground
uv add <package>      # add a runtime dependency (--dev for development tools)
uv tool install .     # install both commands for the current user

tt build                                                   # build the wheel into dist/
tt test-e2e                                                # build, then run the end-to-end tests (needs Docker)
tt -f test-e2e                                             # rebuild and rerun even if no input has changed
tt build && docker run --rm --user "$(id -u):$(id -g)" -v "$PWD:$PWD" -w "$PWD" --security-opt label=disable \
  "$(docker build -q -f tests/e2e/Dockerfile .)" bats tests/e2e -f SIGTERM   # run only tests matching a regex
```

Tasks are defined in `tasktree.yaml` and run with Tasktree (`tt --list`, `tt --docs`).

No unit test runner, linter or type checker is configured yet.

## Structure

The project uses a `src/` layout with the `uv_build` backend. Both commands are declared under `[project.scripts]` in `pyproject.toml`: `aictl` is `main()` in `src/aictl/__init__.py`, and `aid` is `main()` in `src/aictl/daemon.py`.

There is one package, and so one wheel, containing both commands.

The end-to-end tests in `tests/e2e` use BATS and test the built wheel, not the working tree. The image holds only the tools (BATS, uv and Python); the tests install the wheel from `dist/` in the mounted project, using `install_wheel` in `helpers.bash`. `.dockerignore` is an allowlist, so any new file the image needs must be added there, and to the `inputs` of `test-e2e` in `tasktree.yaml`. The image is Alpine-based and has no systemd.
