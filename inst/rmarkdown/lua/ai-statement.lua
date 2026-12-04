--[[
ai-statement.lua: adds a statement on the use of generative AI to a document.

The statement comes from the `ai-statement` field in the YAML header:

  ai-statement: false            # no generative AI was used
  ai-statement: "Free text."     # your own statement
  ai-statement:
    tools: [Claude (Anthropic), DeepL]
    uses: [checking grammar, translating sources]
    text: "Optional free text, which replaces the generated sentence."
    title: "Optional heading"

The filter puts the statement in one of three places:
  1. in a div with the id `ai-statement`, if the document has one
     (write `::: {#ai-statement}` and `:::` where you want it);
  2. in the metadata fields `ai-statement-title` and `ai-statement-text`,
     if `ai-statement-placement` is `meta` (a template then prints them);
  3. at the end of the document, before the references: before a div with
     the id `refs` (and before its heading, if it has a references title
     such as "References" or "Bibliography"), or else before the last
     heading if it has a references title.

If there is no `ai-statement` field, the filter does not change the document.
The R function `iheiddown::ai_statement()` makes the same text.
Keep the two in step.
]]

local stringify = pandoc.utils.stringify

-- Titles of a references section, in lower case
local REFERENCE_TITLES = {}
for _, title in ipairs({ "references", "bibliography", "works cited",
                         "literature", "sources", "références",
                         "bibliographie", "literatur", "literaturverzeichnis",
                         "referencias", "bibliografía", "bibliografia" }) do
  REFERENCE_TITLES[title] = true
end

local DEFAULT_TITLE = "Use of generative AI"
local NO_USE = "No generative AI tools were used in the preparation " ..
  "of this document."
local RESPONSIBILITY = "The author checked all output from these tools " ..
  "and takes full responsibility for the content of this document."

-- The type of a metadata value, for Pandoc 2.17 and later
local function meta_type(value)
  if pandoc.utils.type then return pandoc.utils.type(value) end
  return type(value)
end

-- A metadata value as a list of strings
local function as_strings(value)
  if value == nil then return {} end
  if meta_type(value) == "List" then
    local out = {}
    for _, item in ipairs(value) do table.insert(out, stringify(item)) end
    return out
  end
  return { stringify(value) }
end

-- "a", "a and b", "a, b and c"
local function join_english(items)
  if #items <= 1 then return items[1] or "" end
  return table.concat(items, ", ", 1, #items - 1) .. " and " .. items[#items]
end

-- A metadata value as a list of blocks
local function as_blocks(value)
  local kind = meta_type(value)
  if kind == "Blocks" then return value end
  if kind == "Inlines" then return { pandoc.Para(value) } end
  return { pandoc.Para({ pandoc.Str(stringify(value)) }) }
end

-- A string as a list of blocks, read as Markdown
local function text_blocks(text)
  return pandoc.read(text, "markdown").blocks
end

-- The statement as a list of blocks, or nil if there is none
local function statement_blocks(spec)
  local kind = meta_type(spec)
  if kind == "boolean" then
    if spec then return nil end
    return text_blocks(NO_USE)
  end
  if kind == "table" or kind == "Meta" then
    if spec.text ~= nil then return as_blocks(spec.text) end
    local tools = as_strings(spec.tools)
    if #tools == 0 then return text_blocks(NO_USE) end
    local sentence = "The author used " .. join_english(tools)
    local uses = as_strings(spec.uses)
    if #uses > 0 then
      sentence = sentence .. " for " .. join_english(uses)
    end
    return text_blocks(sentence .. ". " .. RESPONSIBILITY)
  end
  local text = stringify(spec)
  local lower = text:lower()
  if lower == "false" or lower == "none" or lower == "no" then
    return text_blocks(NO_USE)
  end
  return as_blocks(spec)
end

local function statement_title(spec)
  if meta_type(spec) == "table" and spec.title ~= nil then
    return stringify(spec.title)
  end
  return DEFAULT_TITLE
end

function Pandoc(doc)
  local spec = doc.meta["ai-statement"]
  if spec == nil then return nil end
  local blocks = statement_blocks(spec)
  if blocks == nil then return nil end
  local title = statement_title(spec)

  -- 1. A div with the id `ai-statement`
  local found = false
  doc.blocks = doc.blocks:walk({
    Div = function(div)
      if div.identifier ~= "ai-statement" then return nil end
      found = true
      local content = pandoc.List({
        pandoc.Header(1, title, pandoc.Attr("", { "unnumbered" }))
      })
      content:extend(blocks)
      div.content = content
      return div
    end
  })
  if found then return doc end

  -- 2. Metadata fields for the template
  if stringify(doc.meta["ai-statement-placement"] or "") == "meta" then
    doc.meta["ai-statement-title"] = pandoc.MetaInlines({ pandoc.Str(title) })
    doc.meta["ai-statement-text"] = pandoc.MetaBlocks(blocks)
    return doc
  end

  -- 3. The end of the document, before the references
  local section
  if FORMAT:match("pptx") then
    -- PowerPoint starts a slide only at a heading outside a div,
    -- and a level-2 heading gives a slide with a title.
    section = pandoc.List({
      pandoc.Header(2, title, pandoc.Attr("", { "unnumbered" })),
      pandoc.Div(blocks, pandoc.Attr("ai-statement"))
    })
  else
    local div = pandoc.Div(
      { pandoc.Header(1, title, pandoc.Attr("", { "unnumbered" })) },
      pandoc.Attr("ai-statement")
    )
    div.content:extend(blocks)
    section = pandoc.List({ div })
  end
  local function insert_section(i)
    for j, block in ipairs(section) do
      doc.blocks:insert(i + j - 1, block)
    end
  end
  for i, block in ipairs(doc.blocks) do
    if block.t == "Div" and block.identifier == "refs" then
      -- If a references heading comes just before the div,
      -- the statement goes before that heading.
      local previous = doc.blocks[i - 1]
      if previous and previous.t == "Header" and
          REFERENCE_TITLES[stringify(previous.content):lower()] then
        i = i - 1
      end
      insert_section(i)
      return doc
    end
  end
  -- Citeproc can run after this filter and add the references at the end,
  -- under the last heading. If that heading has a references title,
  -- the statement goes before it.
  for i = #doc.blocks, 1, -1 do
    local block = doc.blocks[i]
    if block.t == "Header" then
      if REFERENCE_TITLES[stringify(block.content):lower()] then
        insert_section(i)
        return doc
      end
      break
    end
  end
  insert_section(#doc.blocks + 1)
  return doc
end
