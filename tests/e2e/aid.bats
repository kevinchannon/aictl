bats_require_minimum_version 1.5.0

setup() {
    bats_load_library bats-support
    bats_load_library bats-assert

    AID_LOG="$BATS_TEST_TMPDIR/aid.log"
    # Close fd 3, or bats would wait for the daemon if a test left it running.
    aid >"$AID_LOG" 2>&1 3>&- &
    AID_PID=$!
}

teardown() {
    kill -KILL "$AID_PID" 2>/dev/null || true
    # Reap it here, so that bash does not report the kill in the test output.
    wait "$AID_PID" 2>/dev/null || true
}

# Wait up to 5 seconds for the daemon to write a line of output.
wait_for_output() {
    for _ in {1..50}; do
        [[ $(wc -l <"$AID_LOG") -gt 0 ]] && return
        sleep 0.1
    done
    fail "aid printed nothing within 5 seconds"
}

@test "aid prints its version and keeps running" {
    local version
    version=$(sed -n 's/^version = "\(.*\)"$/\1/p' "$BATS_TEST_DIRNAME/../../pyproject.toml")

    wait_for_output

    run cat "$AID_LOG"
    assert_output "aid $version"
    sleep 0.5
    run kill -0 "$AID_PID"
    assert_success
}

@test "aid exits cleanly on SIGTERM" {
    wait_for_output

    kill -TERM "$AID_PID"

    # timeout(1) cannot run the wait builtin, so a watchdog bounds the wait.
    (sleep 5; kill -KILL "$AID_PID") >/dev/null 2>&1 3>&- &
    local watchdog=$!
    local status_code=0
    wait "$AID_PID" || status_code=$?
    kill "$watchdog" 2>/dev/null || true
    assert_equal "$status_code" 0
}
