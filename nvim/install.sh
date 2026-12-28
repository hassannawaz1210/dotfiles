#!/usr/bin/env bash
# User installation for Ubuntu x86_64. Keep existing tools and config intact.
set -euo pipefail
bin="$HOME/.local/bin"
opt="$HOME/.local/opt"
config="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
mkdir -p "$bin" "$opt" "$(dirname "$config")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

download() {
    curl -fLsS --retry 3 "$1" -o "$tmp/archive"
    echo "$2  $tmp/archive" | sha256sum --check -
    tar -xzf "$tmp/archive" -C "$tmp"
}

if [[ $(uname -sm) == "Linux x86_64" ]]; then
    if [[ ! -e "$bin/nvim" && ! -L "$bin/nvim" ]]; then
        if [[ ! -x "$opt/nvim-0.13.0/bin/nvim" ]]; then
            download https://github.com/neovim/neovim/releases/download/v0.13.0/nvim-linux-x86_64.tar.gz \
                c5729f72f4e1928b5a986237f6b9e0751471724734389c3d6110dab857a805a0
            mv -T "$tmp/nvim-linux-x86_64" "$opt/nvim-0.13.0"
        fi
        ln -s "$opt/nvim-0.13.0/bin/nvim" "$bin/nvim"
    fi

    release=https://github.com/marler8997/anyzig/releases/download/v2026_11_12
    if [[ ! -e "$bin/zig" && ! -L "$bin/zig" ]]; then
        download "$release/anyzig-x86_64-linux.tar.gz" \
            9f58916db9cca5efeb7c0c693a55d327cc9169a78a4919ea9ad1ba959373af89
        install -m755 "$tmp/zig" "$bin/zig"
    fi
    if [[ ! -e "$bin/zls" && ! -L "$bin/zls" ]]; then
        download "$release/anyzls-x86_64-linux.tar.gz" \
            0a2531a293d1cd88d63ed66a905826c1910c3280969446dc6634e85f51930363
        install -m755 "$tmp/zls" "$bin/zls"
    fi
    if [[ ! -s "${XDG_DATA_HOME:-$HOME/.local/share}/anyzig/ad-hoc-version" ]] &&
        "$bin/zig" any version >/dev/null 2>&1; then
        "$bin/zig" any set-ad-hoc-version 0.17.1
    fi
fi

if [[ ! -e "$config" && ! -L "$config" ]]; then
    git clone https://github.com/hassannawaz1210/kickstart.nvim.git "$config"
else
    echo "Keeping existing config at $config"
fi
