package.path = package.path .. ";./core/?.lua;./services/?.lua"

---@author Patryk Molenda <@PatrykMolenda> <kontakt@patrykmolenda.pl>
---@description Main entry point for Servio CLI tool. Parses commands and dispatches to service installers/uninstallers.
---@license MIT

local config    = require "config"
local parser    = require("parser")
local platform  = require("platform")

local function usage()
    print("Usage:")
    print("  servio install <service_name> [--key=value ...]")
    print("  servio uninstall <service_name>")
    print("  servio help")
end

local command, service, flags = parser.parse(arg)

if not command then
    usage()
    os.exit(1)
end

local config, err = config.load("servio.cfg")
if not config then
    print("Error loading configuration: " .. err)
    os.exit(1)
end

if command == 'install' then
    if not service then
        print("Error: Service name is required for install command.")
        usage()
        os.exit(1)
    end


    local ok, installer = pcall(require, service .. ".install")
    if not ok then
        print("Error: Installer for service '" .. service .. "' not found.")
        os.exit(1)
    end

    if config.auto_update then
        print("Auto-update is enabled. Updating system before installation...")
        local updater = require("updater")
        local success, err = updater.update(platform.detect(), require('system').exec)
        if not success then
            print("System update failed: " .. tostring(err))
            os.exit(1)
        end
    end

    local ctx = {
        flags = flags,
        platform = platform.detect(),
        exec = require('system').exec,
        fs = require('fs'),
        config = config
    }

    installer.install(ctx)
end

if command == 'uninstall' then
    if not service then
        print("Error: Service name is required for uninstall command.")
        usage()
        os.exit(1)
    end

    local ok, uninstaller = pcall(require, service .. ".uninstall")
    if not ok then
        print("Error: Uninstaller for service '" .. service .. "' not found.")
        os.exit(1)
    end

    local ctx = {
        platform = platform.detect(),
        exec = require('system').exec,
        fs = require('fs'),
        config = config
    }

    uninstaller.uninstall(ctx)
end

if command == 'help' then
    usage()
end