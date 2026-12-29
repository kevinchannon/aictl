FROM ghcr.io/astral-sh/uv:0.13.8 AS uv

FROM bats/bats:1.14.0
COPY --from=uv /uv /usr/local/bin/uv

# The tests run as the host user, who cannot read root's home directory.
ENV UV_PYTHON_INSTALL_DIR=/opt/uv/python

WORKDIR /build
COPY .python-version ./
RUN uv python install

# Set only now, so that the tests create this directory and can write to it.
ENV UV_CACHE_DIR=/tmp/uv-cache

# The base image's entrypoint is bats itself; Tasktree needs to run a shell.
ENTRYPOINT []
