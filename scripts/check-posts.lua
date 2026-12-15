-- Runs before every build. Every published lab book post must say that its
-- data are simulated or public. Public data need a name or link in data-ref.
-- It cannot tell whether the statement is true: that part is up to you.

local posts = "lab-book/posts"
local problems = {}

local function read_front_matter(path)
  local f = io.open(path, "r")
  if not f then return nil end
  local out, open = {}, false
  for line in f:lines() do
    line = line:gsub("\r$", "")
    if line:match("^%-%-%-%s*$") then
      if open then break end
      open = true
    elseif open then
      local key, value = line:match("^([%w%-]+):%s*(.-)%s*$")
      if key then out[key] = value:gsub("%s+#.*$", ""):gsub("^[\"'](.*)[\"']$", "%1") end
    end
  end
  f:close()
  return out
end

for _, name in ipairs(pandoc.system.list_directory(posts)) do
  if not name:match("^[_%.]") then
    local path = posts .. "/" .. name .. "/index.qmd"
    local meta = read_front_matter(path)
    if meta then
      local source = meta["data-source"]
      if source ~= "simulated" and source ~= "public" then
        table.insert(problems, path .. ": set data-source to simulated or public")
      elseif source == "public" and (meta["data-ref"] or "") == "" then
        table.insert(problems, path .. ": data-source is public, so data-ref must name the dataset")
      end
    end
  end
end

if #problems > 0 then
  io.stderr:write("\nLab book check failed:\n  " .. table.concat(problems, "\n  ") .. "\n\n")
  os.exit(1)
end
