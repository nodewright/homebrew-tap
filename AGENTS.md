# Tap maintenance

This shared tap is maintained through reviewed pull requests. Never push package
updates directly to main or automatically merge pull requests.

Microfat uses authenticated immutable Linux release archives. Do not rewrite or
strip its executables, change its hashes by hand, add unsigned download paths, or
invoke its installer from the cask. Its generator and qualification harness live
in nodewright/microfat at the reviewed commit in microfat-tools.ref.

Run the Task version pinned in `microfat-tools/.config/tool-versions.env`.
`task check` requires the pinned `microfat-tools/.config/tool-versions.env`
checkout and its pinned ShellCheck version, and tests the update script.
`task qualify` requires the pinned upstream tooling checkout at microfat-tools,
the Go version in its go.mod, and the pinned `RUST_VERSION` toolchain with the
host `*-unknown-linux-musl` target from its `.config/tool-versions.env`. It uses
a disposable Homebrew prefix. CI reads Go from the same go.mod and tool versions
from the upstream .config/tool-versions.env.

All Bash scripts use `#!/usr/bin/env bash`, `set -euo pipefail`, and
`IFS=$'\n\t'`. Preserve .shellcheckrc rules without global disables.

Keep microfat automation restricted to Casks/microfat.rb. Future casks have
independent ownership and qualification. No cask is published before its final
public release is authenticated and both native architectures pass qualification.
