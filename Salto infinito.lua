repeat task.wait() until game:IsLoaded()

local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")

getgenv().INF_JUMP = not getgenv().INF_JUMP

if getgenv().INF_JUMP then
    getgenv().INF_JUMP_CONN = UserInputService.JumpRequest:Connect(function()
        if getgenv().INF_JUMP then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end)
else
    if getgenv().INF_JUMP_CONN then
        getgenv().INF_JUMP_CONN:Disconnect()
    end
end
