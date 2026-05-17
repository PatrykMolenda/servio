local Parser = {}

function Parser.parse(args)
    if #args == 0 then
        return nil, nil, {}
    end

    local command = args[1]
    local service = args[2]
    local flags = {}

    for i = 3, #args do
        local k,v = args[i]:match("^%-%-(%w+)=(.+)$")
        if k and v then
            flags[k] = v
        end
    end

    return command, service, flags
end

return Parser