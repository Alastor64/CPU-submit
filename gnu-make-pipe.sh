#!/usr/bin/env bash
# Run GNU Make with its legacy pipe jobserver.
#
# GNU Make 4.4 defaults to a named FIFO under /tmp for parallel job control.
# The OJ build sandbox does not provide that directory, causing errors such as:
#   jobserver mkfifo: /tmp/GMfifo13: No such file or directory
# The pipe implementation has no filesystem dependency. Older Make versions do
# not support the option, so preserve their normal behavior.
set -euo pipefail

make_bin=$(command -v make)
if "$make_bin" --help | grep -q -- '--jobserver-style'; then
  exec "$make_bin" --jobserver-style=pipe "$@"
fi
exec "$make_bin" "$@"
