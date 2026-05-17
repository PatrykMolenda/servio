local Platform = {}

function Platform.detect()
    local f = io.popen("uname -s")
    if not f then return "unknown" end
    local os_name = f:read("*l")
    f:close()

    if os_name == "Linux" then
        return "linux"
    elseif os_name == "Darwin" then
        return "macos"
    elseif os_name:match("BSD") then
        return "bsd"
    else
        return "unknown"
    end
end

return Platform