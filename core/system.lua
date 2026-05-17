local System = {}

function System.exec(cmd)
    print("[EXEC] " .. cmd)
    local ok, _, code = os.execute(cmd)
    if not ok then
        print("Error executing command: " .. cmd)
        return false, code
    end
    return true
end

return System
