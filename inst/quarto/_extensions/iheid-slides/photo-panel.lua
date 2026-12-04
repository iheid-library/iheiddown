-- The photo panels of the Institute's slide layouts, for reveal.js.
-- A chapter slide (a `#` heading) and a closing slide (class `closing`)
-- get a grey panel where the PowerPoint template has a photo.
-- A `photo` attribute on the heading shows that photo in the panel:
--   # A chapter {photo="campus.jpg"}

local function panel(photo)
  local style = ""
  if photo ~= nil and photo ~= "" then
    style = ' style="background-image: url(\'' .. photo:gsub("'", "%%27") .. '\');"'
  end
  return pandoc.RawBlock("html", '<div class="iheid-photo"' .. style .. '></div>')
end

function Pandoc(doc)
  if not quarto.doc.is_format("revealjs") then return nil end
  local blocks = pandoc.List()
  for _, block in ipairs(doc.blocks) do
    blocks:insert(block)
    if block.t == "Header" and not block.classes:includes("inverse") and
        (block.level == 1 or block.classes:includes("closing")) then
      local photo = block.attributes["photo"]
      block.attributes["photo"] = nil
      blocks:insert(panel(photo))
    end
  end
  doc.blocks = blocks
  return doc
end
