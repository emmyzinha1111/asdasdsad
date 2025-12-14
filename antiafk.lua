--// Anti-AFK Melhorado | Bolinha ⛩️ + Animação + Status Visual

task.wait(0.5)

-- Serviços
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local VirtualUser = game:GetService("VirtualUser")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer

-- Criar GUI
local gui = Instance.new("ScreenGui")
gui.Name = "AntiAFK_GUI"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

-- Botão (bolinha)
local button = Instance.new("TextButton")
button.Parent = gui
button.Size = UDim2.new(0, 60, 0, 60)
button.Position = UDim2.new(0.85, 0, 0.3, 0)
button.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
button.Text = "⛩️"
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.Font = Enum.Font.GothamBold
button.TextSize = 22
button.BorderSizePixel = 0
button.Active = true
button.Draggable = true
button.AutoButtonColor = false

-- Deixar redondo
local corner = Instance.new("UICorner", button)
corner.CornerRadius = UDim.new(1, 0)

-- Estado
local ativo = false

-- Função de notificação
local function notify(text)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = "Anti-AFK",
            Text = text,
            Duration = 4
        })
    end)
end

-- Animação de cor
local function tweenColor(color)
    TweenService:Create(
        button,
        TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {BackgroundColor3 = color}
    ):Play()
end

-- Clique no botão
button.MouseButton1Click:Connect(function()
    ativo = not ativo

    if ativo then
        tweenColor(Color3.fromRGB(0, 170, 0)) -- verde
        notify("Anti-AFK ATIVADO ✅")
    else
        tweenColor(Color3.fromRGB(0, 0, 0)) -- preto
        notify("Anti-AFK DESATIVADO ❌")
    end
end)

-- Anti-AFK
player.Idled:Connect(function()
    if ativo then
        VirtualUser:CaptureController()
        VirtualUser:MoveMouse(Vector2.new(math.random(0,5), math.random(0,5)))
        task.wait(0.2)
        VirtualUser:ClickButton2(Vector2.new())
    end
end)
