-- Launch Terminal
hs.hotkey.bind({ "ctrl", "alt", "cmd" }, "k", function()
	local app = hs.application.get("Terminal")

	if not app then
		hs.application.launchOrFocus("Terminal")
		hs.timer.doAfter(0.1, function()
			hs.eventtap.keyStroke({ "cmd" }, "n")
		end)
		return
	end

	app:activate()
	hs.timer.doAfter(0.1, function()
		hs.eventtap.keyStroke({ "cmd" }, "n")
	end)
end)

-- Launch Neovim
hs.hotkey.bind({ "ctrl", "alt", "cmd" }, "n", function()
	local app = hs.application.get("Terminal")

	if not app then
		hs.application.launchOrFocus("Terminal")
		hs.timer.doAfter(0.1, function()
			hs.eventtap.keyStroke({ "cmd" }, "n")
			hs.timer.doAfter(0.1, function()
				hs.eventtap.keyStrokes("nvim")
				hs.eventtap.keyStroke({}, "return")
			end)
		end)
		return
	end

	app:activate()
	hs.timer.doAfter(0.1, function()
		hs.eventtap.keyStroke({ "cmd" }, "n")
		hs.timer.doAfter(0.1, function()
			hs.eventtap.keyStrokes("nvim")
			hs.eventtap.keyStroke({}, "return")
		end)
	end)
end)

-- Launch Zen
hs.hotkey.bind({ "ctrl", "alt", "cmd" }, "z", function()
	hs.execute("open -a Zen")
end)
