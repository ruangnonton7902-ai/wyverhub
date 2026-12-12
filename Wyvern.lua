-- Wyvern Hub - Speed & Jump
-- Untuk game Roblox milik sendiri.
-- Pasang sebagai LocalScript di  > 

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local DEFAULT_SPEED = 10
local DEFAULT_JUMP = 30

local function applySettings()
    local character = player.Character or player.CharacterAdded:Wait()
    local humanoid = character:WaitForChild("Humanoid")
    humanoid.WalkSpeed = DEFAULT_SPEED
    humanoid.UseJumpPower = true
    humanoid.JumpPower = DEFAULT_JUMP
end

if player.Character then
    applySettings()
end

player.CharacterAdded:Connect(function()
    task.wait(0.2)
    applySettings()
end)

-- Ubah nilai DEFAULT_SPEED dan DEFAULT_JUMP di atas untuk mengatur
-- kecepatan berjalan dan kekuatan lompatan karakter.
