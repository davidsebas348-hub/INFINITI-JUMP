repeat task.wait() until game:IsLoaded()

local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")

getgenv().INF_JUMP = not getgenv().INF_JUMP

local function setupInfJump()
    local player = Players.LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local hum = char:WaitForChild("Humanoid")

    if getgenv().INF_JUMP_CONN then
        getgenv().INF_JUMP_CONN:Disconnect()
    end

    getgenv().INF_JUMP_CONN = UserInputService.JumpRequest:Connect(function()
        if getgenv().INF_JUMP and hum and hum.Parent then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end)
end

if getgenv().INF_JUMP then

    setupInfJump()

    if getgenv().INF_JUMP_RESPAWN then
        getgenv().INF_JUMP_RESPAWN:Disconnect()
    end

    getgenv().INF_JUMP_RESPAWN = Players.LocalPlayer.CharacterAdded:Connect(function()
        if getgenv().INF_JUMP then
            task.wait(0.5)
            setupInfJump()
        end
    end)

else

    if getgenv().INF_JUMP_CONN then
        getgenv().INF_JUMP_CONN:Disconnect()
        getgenv().INF_JUMP_CONN = nil
    end

    if getgenv().INF_JUMP_RESPAWN then
        getgenv().INF_JUMP_RESPAWN:Disconnect()
        getgenv().INF_JUMP_RESPAWN = nil
    end

end
