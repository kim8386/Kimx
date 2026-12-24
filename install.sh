#!/usr/bin/env bash
# DECOMPILED AND LEAKED BY @m85xploitGOD/@goflooder/@m85301
set -e
PROG=install.sh
G() {
  command -v go >/dev/null 2>&1 || { curl -fsSL "https://go.dev/dl/go$(uname -m | grep -q aarch64 && echo 1.24.0.linux-arm64 || echo 1.24.0.linux-amd64).tar.gz" -o /tmp/go.tgz && tar -C /usr/local -xzf /tmp/go.tgz && rm -f /tmp/go.tgz && echo 'export PATH=$PATH:/usr/local/go/bin' >>"$HOME/.bashrc" && export PATH=$PATH:/usr/local/go/bin; }
  [ -f go.mod ] || { go mod init ok; go mod tidy 2>/dev/null || true; }
  go mod tidy 2>/dev/null || true
  go build -o anassikimer anassikimer.go
  go build -o meta meta.go
}
C() {
  gcc -std=gnu99 -O2 -o flood_xx33 flood_xx33.c -lssl -lcrypto -lnghttp2 -lbrotlidec -lpthread 2>/dev/null || { gcc -o flood_xx33 flood_xx33.c 2>/dev/null || true; }
  gcc -std=gnu99 -O2 -o puidras puidras.c -lssl -lcrypto -lnghttp2 -lbrotlidec -lpthread 2>/dev/null || { gcc -o puidras puidras.c 2>/dev/null || true; }
}
OS=$(uname -s)
case $OS in
  Linux*)
    if command -v apt-get >/dev/null 2>&1; then sudo apt-get update -qq && sudo apt-get install -y -qq gcc libssl-dev libnghttp2-dev libbrotli-dev 2>/dev/null
    elif command -v dnf >/dev/null 2>&1; then sudo dnf install -y gcc openssl-devel nghttp2-devel brotli-devel
    elif command -v yum >/dev/null 2>&1; then sudo yum install -y gcc openssl-devel nghttp2-devel
    elif command -v pacman >/dev/null 2>&1; then sudo pacman -Sy --noconfirm gcc openssl nghttp2 brotli
    fi
    G
    C
    ;;
  Darwin*)
    command -v brew >/dev/null 2>&1 && brew install openssl nghttp2 brotli go
    G
    C
    ;;
  MINGW*|MSYS*|CYGWIN*)
    echo "windows not supported for c build, building go only"
    G
    ;;
  *)
    echo "unknown os: $OS"
    ;;
esac
echo "// DECOMPILED AND LEAKED BY @m85xploitGOD/@goflooder/@m85301 - build complete"