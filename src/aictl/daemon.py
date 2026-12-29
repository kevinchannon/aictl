"""The aid (AI daemon) service."""

import signal
from importlib.metadata import version

STOP_SIGNALS = (signal.SIGTERM, signal.SIGINT)


def main() -> None:
    # Block the stop signals before announcing startup, so that one arriving at
    # any later point is held for sigwait() rather than killing the process.
    signal.pthread_sigmask(signal.SIG_BLOCK, STOP_SIGNALS)

    # Flushed because stdout is buffered when it is a file, pipe or the journal.
    print(f"aid {version('aictl')}", flush=True)

    signal.sigwait(STOP_SIGNALS)
