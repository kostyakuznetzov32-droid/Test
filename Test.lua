local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local lp = Players.LocalPlayer

getgenv().TouchFling = true -- поставь false чтобы выключить

RunService.Heartbeat:Connect(function()
    if not getgenv().TouchFling then return end
    
    local char = lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    
    local oldVel = hrp.Velocity
    hrp.Velocity = oldVel * 10000 + Vector3.new(0, 10000, 0)
    RunService.RenderStepped:Wait()
    hrp.Velocity = oldVel
    RunService.Stepped:Wait()
    hrp.Velocity = oldVel + Vector3.new(0, 0.1, 0)
end)
