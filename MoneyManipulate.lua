local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local pgui = lp:WaitForChild("PlayerGui")

-- 1. PRO MONEY EXPLOIT UI (Draggable & Custom Input)
local screenGui = Instance.new("ScreenGui", pgui)
screenGui.Name = "MoneySmasherV37"

local main = Instance.new("Frame", screenGui)
main.Size = UDim2.new(0, 300, 0, 200)
main.Position = UDim2.new(0.4, 0, 0.4, 0)
main.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
main.Active = true
main.Draggable = true

local corner = Instance.new("UICorner", main)

local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1, 0, 0, 40)
title.Text = "MONEY MULTIPLIER PRO"
title.TextColor3 = Color3.new(1, 0.8, 0)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold

local inputAmount = Instance.new("TextBox", main)
inputAmount.Size = UDim2.new(0, 260, 0, 40)
inputAmount.Position = UDim2.new(0, 20, 0, 50)
inputAmount.PlaceholderText = "ENTER AMOUNT (e.g. 9999999)"
inputAmount.Text = ""
inputAmount.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
inputAmount.TextColor3 = Color3.new(1, 1, 1)

local btnSet = Instance.new("TextButton", main)
btnSet.Size = UDim2.new(0, 260, 0, 50)
btnSet.Position = UDim2.new(0, 20, 0, 100)
btnSet.Text = "INJECT MONEY VALUE"
btnSet.BackgroundColor3 = Color3.fromRGB(0, 100, 0)
btnSet.TextColor3 = Color3.new(1, 1, 1)
btnSet.Font = Enum.Font.GothamBold

local status = Instance.new("TextLabel", main)
status.Size = UDim2.new(1, 0, 0, 30)
status.Position = UDim2.new(0, 0, 0, 160)
status.Text = "IDLE - WAITING FOR INPUT"
status.TextColor3 = Color3.new(0.7, 0.7, 0.7)
status.BackgroundTransparency = 1

-- 2. DEEP VALUE SEARCH & INJECTION
local function injectMoney(val)
    local targetValue = tonumber(val)
    if not targetValue then return end

    -- A. Search Leaderstats (Standard)
    local stats = lp:FindFirstChild("leaderstats")
    if stats then
        for _, v in pairs(stats:GetChildren()) do
            if v:IsA("NumberValue") or v:IsA("IntValue") then
                v.Value = targetValue
                status.Text = "SUCCESS: LEADERSTATS UPDATED"
            end
        end
    end

    -- B. Search Player Attributes (Modern Roblox Style)
    local attrs = lp:GetAttributes()
    for name, _ in pairs(attrs) do
        if name:lower():match("money") or name:lower():match("rp") or name:lower():match("cash") then
            lp:SetAttribute(name, targetValue)
            status.Text = "SUCCESS: ATTRIBUTE UPDATED"
        end
    end

    -- C. Visual UI Spoofing (Screenshot Mode)
    -- Mencari label uang di kanan atas secara otomatis berdasarkan pola angka
    for _, v in pairs(pgui:GetDescendants()) do
        if v:IsA("TextLabel") and (v.Text:match("%d+,%d+,%d+") or v.Text:match("RP")) then
            v.Text = "RP " .. string.format("%.0f", targetValue):reverse():gsub("(%d%d%d)","%1,"):reverse():gsub("^,","")
            status.Text = "SUCCESS: VISUAL SPOOFED"
        end
    end
end

btnSet.MouseButton1Click:Connect(function()
    injectMoney(inputAmount.Text)
end)