local roots = {
	"/Users/gjx/Library/CloudStorage/OneDrive-Personal/Pictures/Memory",
	"/Users/gjx/OneDrive/Pictures/Memory",
}
local base_url = "https://memories.vluv.space/photos/"

local selected_or_hovered = ya.sync(function()
	local files = {}
	local function add(file)
		local relative
		for _, root in ipairs(roots) do
			if file.url:starts_with(root) then
				relative = tostring(file.url:strip_prefix(root))
				break
			end
		end
		files[#files + 1] = {
			relative = relative,
			stem = file.url.stem,
			is_dir = file.cha.is_dir,
		}
	end

	for _, file in pairs(cx.active.selected) do
		add(file)
	end
	if #files == 0 and cx.active.current.hovered then
		add(cx.active.current.hovered)
	end
	return files
end)

local function notify(content, level)
	ya.notify { title = "Copy Memory URL", content = content, level = level, timeout = 3 }
end

local function encode_path(path)
	-- Keep UTF-8 and directory separators readable; encode URL/Markdown delimiters.
	return (path:gsub("[^A-Za-z0-9%-%._~/\128-\255]", function(char)
		return string.format("%%%02X", string.byte(char))
	end))
end

return {
	entry = function()
		local files = selected_or_hovered()
		if #files == 0 then
			return notify("请先选择文件", "warn")
		end

		local links = {}
		for _, file in ipairs(files) do
			if not file.relative or file.relative == "" then
				return notify("仅支持 Pictures/Memory 目录下的文件", "warn")
			elseif file.is_dir then
				return notify("请选择文件，不能复制文件夹链接", "warn")
			end

			-- Lua's locale-sensitive %p/%c classes can match bytes inside UTF-8 names.
			local alt = file.stem:gsub("([\\%[%]`*_<>])", "\\%1"):gsub("[\0-\31\127]", " ")
			links[#links + 1] = string.format("![%s](%s%s)", alt, base_url, encode_path(file.relative))
		end

		ya.clipboard(table.concat(links, "\n"))
		notify(string.format("已复制 %d 个 Markdown 图片链接", #links), "info")
	end,
}
