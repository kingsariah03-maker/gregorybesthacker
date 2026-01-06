-- Paste your ENTIRE improved script here (whitelist + body adjust functions)
local function adjustBodyParameter(param, value)
    local args = { param, value }
    game:GetService("ReplicatedStorage"):WaitForChild("events"):WaitForChild("AdjustBody"):FireServer(unpack(args))
end

local whitelist = {
    ["Obbymaster12211"] = true,
    ["peeskiending"] = true,
    ["Icantbebeatsorry"] = true,
    ["Testyourluckponk"] = true,
}

local player = game.Players.LocalPlayer
local playerName = string.lower(player.Name)

local lowerWhitelist = {}
for name, allowed in pairs(whitelist) do
    lowerWhitelist[string.lower(name)] = allowed
end

if not lowerWhitelist[playerName] then
    player:Kick("❌ Not whitelisted.")
    return
end

adjustBodyParameter("Height", 10)
adjustBodyParameter("Width", 10)
adjustBodyParameter("Depth", 10)
adjustBodyParameter("Head", 10)

print("✅ Body adjusted for " .. player.Name)
