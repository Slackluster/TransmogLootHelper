local appName, app = ...
local api = app.api

app.Event:Register("ADDON_LOADED", function(addOnName, containsBindings)
	if not (addOnName == appName and app.Settings.overlay) then return end

	EventUtil.ContinueOnAddOnLoaded("Baganator", function()
		Baganator.API.RegisterCornerWidget("Transmog Loot Helper", "transmogloothelper",
			function(icon, itemDetails)
				if not itemDetails.itemLink then
					return app:ApplyItemOverlay(icon.overlay, nil)
				end
				return app:ApplyItemOverlay(icon.overlay, itemDetails.itemLink, nil, { hasLoot = itemDetails.hasLoot }, true, itemDetails)
			end,
			function(itemButton)
				local overlay = CreateFrame("Frame", nil, itemButton)
				app:CreateItemOverlay(overlay)
				overlay.icon.padding = -2
				overlay.icon.overlay = overlay
				return overlay.icon
			end,
			{ corner = "top_right", priority = 1 }
		)
	end)
end)
