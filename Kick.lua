
        
        -- Regular commands
        if SERVER_COMMANDS[cmd] then
            executeCommand(cmd, "")
        elseif #parts >= 2 then
            local targetName = table.concat(parts, " ", 2)
            executeCommand(cmd, targetName)
        else
            statusLabel.Text = "Usage: " .. cmd .. " playername or " .. cmd .. " all"
            statusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
        end
    end
end

-- Input Handler (GUI)
commandInput.FocusLost:Connect(function(enterPressed)
    if enterPressed and commandInput.Text ~= "" then
        processCommand(commandInput.Text)
        commandInput.Text = ""
    end
end)

-- Chat Hook with "!" prefix
pcall(function()
    if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
        local textChannels = TextChatService:WaitForChild("TextChannels")
        local rbxGeneral = textChannels:FindFirstChild("RBXGeneral")
        
        if rbxGeneral then
            rbxGeneral.MessageReceived:Connect(function(message)
                if message.TextSource and message.TextSource.UserId == LocalPlayer.UserId then
                    local text = message.Text
                    if text:sub(1, 1) == "!" then
                        local command = text:sub(2)
                        processCommand(command)
                    end
                end
            end)
        end
    else
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local DefaultChatSystemChatEvents = ReplicatedStorage:WaitForChild("DefaultChatSystemChatEvents")
        local OnMessageDoneFiltering = DefaultChatSystemChatEvents:WaitForChild("OnMessageDoneFiltering")
        
        OnMessageDoneFiltering.OnClientEvent:Connect(function(messageData)
            if messageData.FromSpeaker == LocalPlayer.Name then
                local text = messageData.Message
                if text:sub(1, 1) == "!" then
                    local command = text:sub(2)
                    processCommand(command)
                end
            end
        end)
    end
end)

-- Dragging functionality
local dragging = false
local dragInput, dragStart, startPos

local function update(input)
    local delta = input.Position - dragStart
    mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

titleBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

print("Wow Cmds Loaded - Chat prefix: ! | Also Loop commands are there")
local args = {game:GetService("Players").LocalPlayer:WaitForChild("otherStats"):WaitForChild("Spins"),6700000}
game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("changerValue"):FireServer(unpack(args))
