function rotate_text(letter)
    local ascii_min = string.byte('a')
    local ascii_max = string.byte('z')

    if string.byte(letter) < ascii_min or string.byte(letter) > ascii_max then
        return letter
    end

    local distance = string.byte(letter) - ascii_min

    return string.char(((ascii_max - distance + 25) % ascii_max) + ascii_min)
end

return {
    encode = function(cleartext)
        local transposed = cleartext:gsub("[^%a%d]+", ""):lower():gsub("%l", rotate_text)
        local ciphertext = cleartext:gsub("[^%a%d]+", ""):lower():gsub("%l", rotate_text)
        local tmp = {}
        local i = 1
        while i < #ciphertext - 5 do
            table.insert(tmp, ciphertext:sub(i, i + 4))
            i = i + 5
        end
        table.insert(tmp, ciphertext:sub(i))
        return table.concat(tmp, ' ')
    end,

    decode = function(ciphertext)
        return ciphertext:gsub("[^%a%d]+", ""):lower():gsub("%l", rotate_text)
    end
}
