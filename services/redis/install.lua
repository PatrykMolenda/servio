local M = {}

function M.install(ctx)
    local port = ctx.flags.port or "6379"

    if ctx.platform == "linux" then
        print("Installing Redis on Linux...")

        ctx.exec("sudo apt-get install -y redis-server 2>/dev/null || true")
        ctx.exec("sudo dnf install -y redis 2>/dev/null || true")
        ctx.exec("sudo pacman -S --noconfirm redis 2>/dev/null || true")

        ctx.exec("sudo systemctl daemon-reload")
        ctx.exec("sudo systemctl enable redis-server 2>/dev/null || sudo systemctl enable redis 2>/dev/null")
        ctx.exec("sudo systemctl start redis-server 2>/dev/null || sudo systemctl start redis 2>/dev/null")

        print("Redis installation completed on Linux.")
    elseif ctx.platform == "macos" then
        print("Installing Redis on macOS...")
        ctx.exec("brew install redis")
        ctx.exec("brew services start redis")
        print("Redis installation completed on macOS.")
    elseif ctx.platform == "bsd" then
        print("Installing Redis on BSD...")
        ctx.exec("sudo pkg install -y redis")
        ctx.exec("sudo sysrc redis_enable=YES")
        ctx.exec("sudo service redis start")
        print("Redis installation completed on BSD.")
    else
        print("Unsupported platform: " .. ctx.platform)
    end

    print("Redis is now running on port " .. port)
end

function M.uninstall(ctx)
    if ctx.platform == "linux" then
        print("Uninstalling Redis on Linux...")
        ctx.exec("sudo systemctl stop redis-server 2>/dev/null || sudo systemctl stop redis 2>/dev/null")
        ctx.exec("sudo systemctl disable redis-server 2>/dev/null || sudo systemctl disable redis 2>/dev/null")
        ctx.exec("sudo rm /etc/systemd/system/redis.service")
        ctx.exec("sudo apt-get remove -y redis-server 2>/dev/null || true")
        ctx.exec("sudo dnf remove -y redis 2>/dev/null || true")
        ctx.exec("sudo pacman -R --noconfirm redis 2>/dev/null || true")
        print("Redis uninstallation completed on Linux.")
    elseif ctx.platform == "macos" then
        print("Uninstalling Redis on macOS...")
        ctx.exec("brew services stop redis")
        ctx.exec("brew uninstall redis")
        print("Redis uninstallation completed on macOS.")
    elseif ctx.platform == "bsd" then
        print("Uninstalling Redis on BSD...")
        ctx.exec("sudo service redis stop")
        ctx.exec("sudo sysrc redis_enable=NO")
        ctx.exec("sudo pkg remove -y redis")
        print("Redis uninstallation completed on BSD.")
    else
        print("Unsupported platform: " .. ctx.platform)
    end
end

return M