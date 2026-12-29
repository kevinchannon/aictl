PROJECT_ROOT=$(cd "$BATS_TEST_DIRNAME/../.." && pwd)

# Install the built wheel under the given directory, as a user would with
# `uv tool install`, and put its commands on the PATH.
install_wheel() {
    export UV_TOOL_DIR="$1/tools"
    export UV_TOOL_BIN_DIR="$1/bin"
    export PATH="$UV_TOOL_BIN_DIR:$PATH"
    uv tool install --python "$(<"$PROJECT_ROOT/.python-version")" "$PROJECT_ROOT"/dist/aictl-*.whl
}

project_version() {
    sed -n 's/^version = "\(.*\)"$/\1/p' "$PROJECT_ROOT/pyproject.toml"
}
