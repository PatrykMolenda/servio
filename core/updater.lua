local Updater = {}

function Updater.update(platform, exec)
    print("Updating system packages...")
    local cmd
    if platform == "linux" then
        cmd = "sudo apt update && sudo apt upgrade -y"
    elseif platform == "macos" then
        cmd = "brew update && brew upgrade"
    elseif platform == "bsd" then
        cmd = "sudo pkg update && sudo pkg upgrade -y"
    else
        return false, "Unsupported platform: " .. platform
    end

    local success, err = exec(cmd)
    if not success then
        return false, err
    end

    print("System update completed successfully.")
    return true
end

return Updater