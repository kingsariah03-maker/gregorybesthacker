print("🔄 Script loaded!")

local whitelist = {
    ["kingsariah03-maker"] = true,  -- YOUR username
    ["Obbymaster12211"] = true,
    ["peeskiending"] = true,
    ["Icantbebeatsorry"] = true,
    ["Testyourluckponk"] = true,
}

local player = game.Players.LocalPlayer
print("👤 Player:", player.Name)

if not whitelist[player.Name] then
    print("❌ Not whitelisted!")
    player:Kick("Not whitelisted")
    return
end

print("✅ Whitelisted!")

local function adjustBodyParameter(param, value)
    print("Adjusting", param, value)
    local args = { param, value }
    game:GetService("ReplicatedStorage"):WaitForChild("events"):WaitForChild("AdjustBody"):FireServer(unpack(args))
end

-- Adjust body
adjustBodyParameter("Height", 10)
adjustBodyParameter("Width", 10)
adjustBodyParameter("Depth", 10)
adjustBodyParameter("Head", 10)

print("🎉 Body adjusted!")
