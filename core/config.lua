local Config = {}

function Config.load(path)
    local file, err = io.open(path, "r")
    if not file then
        return nil, "Could not open file: " .. tostring(err)
    end

    local config = {}

    for line in file:lines() do
        -- Trim whitespace
        line = line:gsub("^%s*(.-)%s*$", "%1")

        -- Skip empty lines or comments
        if line ~= "" and not line:match("^[#;]") then
            -- Split on the first '='
            local key, value = line:match("^([^=]+)=(.*)$")

            if key and value then
                key = key:gsub("^%s*(.-)%s*$", "%1") -- trim key
                value = value:gsub("^%s*(.-)%s*$", "%1") -- trim value

                -- Auto-convert types
                if value == "true" then
                    value = true
                elseif value == "false" then
                    value = false
                elseif tonumber(value) then
                    value = tonumber(value)
                elseif value:match('^"(.*)"$') then
                    -- Remove surrounding quotes
                    value = value:match('^"(.*)"$')
                end

                config[key] = value
            end
        end
    end

    file:close()
    return config
end

return Config