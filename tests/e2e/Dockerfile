FROM ghcr.io/astral-sh/uv:0.13.8 AS uv

FROM bats/bats:1.14.0
COPY --from=uv /uv /usr/local/bin/uv

# Shared locations, because the tests run as the host user rather than root.
ENV UV_PYTHON_INSTALL_DIR=/opt/uv/python \
    UV_TOOL_DIR=/opt/uv/tools \
    UV_TOOL_BIN_DIR=/usr/local/bin

WORKDIR /build
COPY .python-version ./
RUN uv python install

# Install as a user would, so the tests exercise the real commands.
COPY pyproject.toml uv.lock README.md ./
COPY src ./src
RUN uv tool install --python "$(cat .python-version)" .

# The base image's entrypoint is bats itself; Tasktree needs to run a shell.
ENTRYPOINT []
