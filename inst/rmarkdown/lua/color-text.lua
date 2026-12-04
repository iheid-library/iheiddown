-- A function to color text in HTML, LaTeX and Typst outputs.
-- Source: https://yihui.org/rmarkdown-cookbook/font-color.html
Span = function(el)
  color = el.attributes['color']
  -- if no color attribute, return unchange
  if color == nil then return el end
  
  -- transform to <span style="color: red;"></span>
  if FORMAT:match 'html' then
    -- remove color attributes
    el.attributes['color'] = nil
    -- use style attribute instead
    el.attributes['style'] = 'color: ' .. color .. ';'
    -- return full span element
    return el
  elseif FORMAT:match 'latex' then
    -- remove color attributes
    el.attributes['color'] = nil
    -- encapsulate in latex code
    table.insert(
      el.content, 1,
      pandoc.RawInline('latex', '\\textcolor{'..color..'}{')
    )
    table.insert(
      el.content,
      pandoc.RawInline('latex', '}')
    )
    -- returns only span content
    return el.content
  elseif FORMAT:match 'typst' then
    el.attributes['color'] = nil
    -- a colour name such as "gray", or a hex code such as "#E2001A"
    local fill = color
    if color:sub(1, 1) == '#' then fill = 'rgb("' .. color .. '")' end
    table.insert(el.content, 1, pandoc.RawInline('typst', '#text(fill: ' .. fill .. ')['))
    table.insert(el.content, pandoc.RawInline('typst', ']'))
    return el.content
  else
    -- for other format return unchanged
    return el
  end
end