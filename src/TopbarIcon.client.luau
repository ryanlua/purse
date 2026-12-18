--!strict

const BackpackScript = require(script.Parent)
const Icon = require("@Packages/topbarplus")

const icon = Icon.new()
icon:modifyTheme({
	{ "IconLabel", "AutoLocalize", false },
	{ "PaddingLeft", "Size", UDim2.new(0, 3, 1, 0) },
	{ "PaddingRight", "Size", UDim2.new(0, 3, 1, 0) },
	{ "IconLabel", "TextSize", 24 },
})
icon:setLabel("backpack")
icon:setOrder(-1)
icon:setTextSize(24)
icon:setTextFont(
	"rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json",
	Enum.FontWeight.Bold,
	Enum.FontStyle.Normal,
	"Selected"
)
icon:setTextFont(
	"rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json",
	Enum.FontWeight.Regular,
	Enum.FontStyle.Normal,
	"Deselected"
)
const toggleKey: Enum.KeyCode = script.Parent:GetAttribute("ToggleKey") or Enum.KeyCode.Backquote
icon:bindToggleKey(toggleKey)
icon:autoDeselect(false)
icon:setCaption("Inventory")

BackpackScript.StateChanged.Event:Connect(function(isNowOpen)
	if isNowOpen then
		icon:select()
	else
		icon:deselect()
	end
end)

icon.toggled:Connect(function(_isSelected, fromSource)
	if fromSource == "User" then
		if BackpackScript.OpenClose then
			BackpackScript.OpenClose()
		end
	end
end)
