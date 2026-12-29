setup() {
    bats_load_library bats-support
    bats_load_library bats-assert
    bats_load_library bats-file
    load helpers
}

@test "the wheel installs and provides aid" {
    # Not with 'run', which would lose the PATH that install_wheel sets.
    install_wheel "$BATS_TEST_TMPDIR"

    assert_file_executable "$UV_TOOL_BIN_DIR/aid"
    assert_equal "$(command -v aid)" "$UV_TOOL_BIN_DIR/aid"

    run uv tool list
    assert_success
    assert_line "aictl v$(project_version)"
}
