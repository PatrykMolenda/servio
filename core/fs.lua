local FS = {}

function FS.write(path, content)
    local f = assert(io.open(path, "w"))
    f:write(content)
    f:close()
end

function FS.read(path)
    local f = io.open(path, "r")
    if not f then return nil end
    local c = f:read("*a")
    f:close()
    return c
end

return FS