color_map = {
  black  = 0,
  brown  = 1,
  red    = 2,
  orange = 3,
  yellow = 4,
  green  = 5,
  blue   = 6,
  violet = 7,
  grey   = 8,
  white  = 9,
}

return {
  color_code = function(color)
    return color_map[color]
  end,
  
  colors = function()
    local colors = {}
    for key, _ in pairs(color_map) do
      table.insert(colors, key)
    end
    table.sort(colors, function(a, b)
      return color_map[a] < color_map[b]
    end)
    return colors
  end
}
