#!/usr/bin/env sh

set -e

echo "=== SERVIO INSTALLER ==="

OS=$(uname -s)

case "$OS" in
    Linux)
        PLATFORM="linux"
        ;;
    Darwin)
        PLATFORM="macos"
        ;;
    FreeBSD|OpenBSD|NetBSD)
        PLATFORM="bsd"
        ;;
    *)
        echo "Unsupported operating system: $OS"
        exit 1
        ;;
esac

echo "Detected platform: $PLATFORM"

install_lua_linux() {
    echo "Installing Lua on Linux..."
    if command -v apt-get >/dev/null 2>&1; then
        sudo apt-get update
        sudo apt-get install -y lua5.3
    elif command -v dnf >/dev/null 2>&1; then
        sudo dnf install -y lua
    elif command -v pacman >/dev/null 2>&1; then
        sudo pacman -Sy --noconfirm lua
    else
        echo "Unsupported package manager. Please install Lua manually."
        exit 1
    fi
}

install_lua_macos() {
    echo "Installing Lua on macOS..."
    if command -v brew >/dev/null 2>&1; then
        brew install lua
    else
        echo "Homebrew is not installed. Please install Homebrew and try again."
        exit 1
    fi
}

install_lua_bsd() {
    echo "Installing Lua on BSD..."
    if command -v pkg >/dev/null 2>&1; then
        sudo pkg install -y lua
    else
        echo "Unsupported package manager. Please install Lua manually."
        exit 1
    fi
}

if ! command -v lua >/dev/null 2>&1; then
    case "$PLATFORM" in
        linux)
            install_lua_linux
            ;;
        macos)
            install_lua_macos
            ;;
        bsd)
            install_lua_bsd
            ;;
    esac
else
    echo "Lua is already installed."
fi

INSTALL_DIR="/usr/local/share/servio"
BIN_PATH="/usr/local/bin/servio"

echo "Installing Servio to $INSTALL_DIR..."
sudo mkdir -p "$INSTALL_DIR"
sudo mkdir -p "$INSTALL_DIR/services"

sudo cp -r core "$INSTALL_DIR/"
sudo cp servio.lua "$INSTALL_DIR/"

echo "#!/usr/bin/env sh
lua $INSTALL_DIR/servio.lua \"\$@\"" | sudo tee "$BIN_PATH" > /dev/null
sudo chmod +x "$BIN_PATH"

echo "Servio installed successfully!"

echo "=== INSTALLATION COMPLETE ==="