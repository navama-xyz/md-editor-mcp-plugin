#!/bin/sh
# Builds dist/md-editor-mcp-plugin-<version>-linux-x86_64.so and its
# SHA256SUMS in md-editor's RHEL 9 build container, so the plugin loads on
# RHEL 9 and later and on Fedora, like md-editor itself.
#
# Usage: scripts/build.sh [VERSION]
#   VERSION  the tag being released, e.g. v0.1.0. It must match Cargo.toml's
#            version, which the plugin reports to md-editor. Without it,
#            Cargo.toml's version.
# Set CONTAINER_ENGINE=docker (or podman); by default Podman when installed,
# otherwise Docker. BUILD_IMAGE overrides the image.
set -eu
cd "$(dirname "$0")/.."

cargo_version=$(sed -n 's/^version = "\(.*\)"$/\1/p' Cargo.toml | head -n 1)
version=${1:-$cargo_version}
version=${version#v}
if [ "$version" != "$cargo_version" ]; then
    echo "Tag v$version doesn't match Cargo.toml's version $cargo_version." >&2
    exit 1
fi

engine=${CONTAINER_ENGINE:-}
if [ -z "$engine" ]; then
    if command -v podman >/dev/null 2>&1; then
        engine=podman
    elif command -v docker >/dev/null 2>&1; then
        engine=docker
    else
        echo "Podman or Docker is needed: sudo dnf install podman" >&2
        exit 1
    fi
fi
image=${BUILD_IMAGE:-docker.io/zukidocker/navama:md-editor-build}
out="md-editor-mcp-plugin-$version-linux-x86_64.so"

# Docker runs as root: the container gives the files back to this user.
owner=""
if [ "$engine" = docker ]; then
    owner="chown -R $(id -u):$(id -g) dist target/container"
fi

echo "==> Building $out in $image ($engine)"
$engine run --rm -v "$PWD:/src:z" -w /src "$image" sh -c "
    set -e
    cargo build --release --locked --target-dir target/container
    mkdir -p dist
    cp target/container/release/libmd_editor_mcp_plugin.so dist/$out
    $owner
"
(cd dist && sha256sum "$out" > SHA256SUMS)
ls -l "dist/$out"
cat dist/SHA256SUMS
