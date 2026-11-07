--- @since 26.9.1
--- Finder-like delete. macOS only; other platforms keep yazi's built-in `remove`.
---
--- 1. The selected (or hovered) files are moved to the Trash without asking, like
---    Finder's "Move to Trash".
--- 2. Items the system refuses to trash (e.g. `.DS_Store` in a OneDrive folder: its
---    File Provider allows deleting but not trashing) are listed in a confirmation
---    dialog and, if confirmed, deleted immediately, like Finder's "Delete Immediately".

local TRASH = "/usr/bin/trash" -- Apple's trash CLI, ships with macOS 15+
local BATCH = 100 -- paths per `trash` call, keeps argv far below ARG_MAX
local SHOWN = 6 -- names listed in the confirmation dialog

local targets = ya.sync(function()
	local urls = {}
	for _, file in pairs(cx.active.selected) do
		urls[#urls + 1] = file.url
	end
	if #urls == 0 and cx.active.current.hovered then
		urls[1] = cx.active.current.hovered.url
	end
	return urls
end)

local function supported(urls)
	if ya.target_os() ~= "macos" or not fs.cha(Url(TRASH)) then
		return false
	end
	for _, url in ipairs(urls) do
		-- Only local paths can be handed to `trash`; remote/archive URLs go to yazi.
		if not (url.spec.is_regular or url.spec.is_search) then
			return false
		end
	end
	return true
end

local function move_to_trash(urls)
	for i = 1, #urls, BATCH do
		local paths = {}
		for j = i, math.min(i + BATCH - 1, #urls) do
			paths[#paths + 1] = tostring(urls[j].path)
		end
		-- Failures are detected afterwards by checking what still exists.
		Command(TRASH):arg(paths):status()
	end
end

local function leftovers(urls)
	local stuck = {}
	for _, url in ipairs(urls) do
		-- Don't follow symlinks: a link to a directory is removed as a link.
		local cha = fs.cha(url, false)
		if cha then
			stuck[#stuck + 1] = { url = url, is_dir = cha.is_dir }
		end
	end
	return stuck
end

local function delete_immediately(stuck)
	local body = {
		"These items can't be moved to the Trash.",
		"They will be deleted immediately. You can't undo this action.",
		"",
	}
	for i, item in ipairs(stuck) do
		if i > SHOWN then
			body[#body + 1] = string.format("  … and %d more", #stuck - SHOWN)
			break
		end
		body[#body + 1] = "  " .. (item.url.name or tostring(item.url))
	end

	local confirmed = ya.confirm {
		pos = { "center", w = 66, h = #body + 4 },
		title = string.format("Delete %d item%s immediately?", #stuck, #stuck == 1 and "" or "s"),
		body = body,
	}
	if not confirmed then
		return false
	end

	local failed = {}
	for _, item in ipairs(stuck) do
		local ok, err = fs.remove(item.is_dir and "dir_all" or "file", item.url)
		if not ok then
			failed[#failed + 1] = string.format("%s: %s", item.url.name or tostring(item.url), tostring(err))
		end
	end
	if #failed > 0 then
		ya.notify {
			title = "Delete immediately",
			content = table.concat(failed, "\n"),
			timeout = 10,
			level = "error",
		}
	end
	return true
end

return {
	entry = function()
		local urls = targets()
		if #urls == 0 then
			return
		end
		if not supported(urls) then
			return ya.emit("remove", {})
		end

		move_to_trash(urls)
		local stuck = leftovers(urls)
		if #stuck == 0 or delete_immediately(stuck) then
			ya.emit("escape", { select = true })
		end
	end,
}
