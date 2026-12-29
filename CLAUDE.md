# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

`aictl` is a command-line tool for managing, running and interfacing with local LLMs. It is not a library: people run the `aictl` executable, and nothing is expected to import the package. There is no public Python API to preserve.

## Commands

The project is managed with uv.

```sh
uv run aictl          # run the tool from the working tree
uv add <package>      # add a runtime dependency (--dev for development tools)
uv build              # build the sdist and wheel into dist/
uv tool install .     # install the aictl command for the current user
```

No test runner, linter or type checker is configured yet.

## Structure

The project uses a `src/` layout with the `uv_build` backend. The `aictl` command is declared under `[project.scripts]` in `pyproject.toml` and points to `main()` in `src/aictl/__init__.py`; if `main()` moves, update that entry too.
