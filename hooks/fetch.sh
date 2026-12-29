# Sourced by the pre-commit hook and the GitHub Action.
# tfscan_binary prints the path of the scanner: TFSCAN_BIN if set, otherwise the released Linux
# binary, downloaded once and checked against its SHA-256.
tfscan_binary() (
    set -euo pipefail
    version=v0.1.0
    sha256=48cb2ff5de1a64009adba400cffa945674bdcd3c6a2e725503d300b6e316bde7
    url=https://github.com/shramanb113/tfscan-blood/releases/download/$version/tfscan-linux-x86_64.tar.gz

    if [ -n "${TFSCAN_BIN:-}" ]; then
        echo "$TFSCAN_BIN"
        return
    fi
    if [ "$(uname -s)-$(uname -m)" != "Linux-x86_64" ]; then
        echo "tfscan: no released binary for $(uname -s) $(uname -m); set TFSCAN_BIN to your own build" >&2
        exit 2
    fi
    cache=${XDG_CACHE_HOME:-$HOME/.cache}/tfscan/$version
    bin=$cache/tfscan-linux-x86_64/tfscan
    if [ ! -x "$bin" ]; then
        mkdir -p "$cache"
        tmp=$(mktemp -d "$cache/download.XXXXXX")
        trap 'rm -rf "$tmp"' EXIT
        curl -fsSL "$url" -o "$tmp/tfscan.tar.gz"
        echo "$sha256  $tmp/tfscan.tar.gz" | sha256sum -c --quiet - >&2
        tar -xzf "$tmp/tfscan.tar.gz" -C "$cache"
    fi
    echo "$bin"
)
