local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

if CoreGui:FindFirstChild("TomateHub_Ultimate") then CoreGui.TomateHub_Ultimate:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TomateHub_Ultimate"
ScreenGui.Parent = CoreGui

local LoggedIn = false
local CurrentPage = nil

-- // FUNÇÃO DE ARRASTAR //
local function MakeDraggable(gui)
    local dragging, dragInput, dragStart, startPos
    gui.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true; dragStart = input.Position; startPos = gui.Position
        end
    end)
    gui.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then dragInput = input end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            gui.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    gui.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end end)
end

-- // TELA DE LOGIN //
local LoginFrame = Instance.new("Frame")
LoginFrame.Size = UDim2.new(0, 380, 0, 260)
LoginFrame.Position = UDim2.new(0.5, -190, 0.5, -130)
LoginFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
LoginFrame.Parent = ScreenGui
Instance.new("UICorner", LoginFrame)
local LStroke = Instance.new("UIStroke", LoginFrame)
LStroke.Color = Color3.fromRGB(200, 0, 0)

local KeyInput = Instance.new("TextBox")
KeyInput.Size = UDim2.new(0.8, 0, 0, 45)
KeyInput.Position = UDim2.new(0.1, 0, 0.35, 0)
KeyInput.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
KeyInput.PlaceholderText = "COLE SUA KEY AQUI"
KeyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyInput.Text = ""
KeyInput.Parent = LoginFrame
Instance.new("UICorner", KeyInput)

local EnterBtn = Instance.new("TextButton")
EnterBtn.Size = UDim2.new(0.8, 0, 0, 45)
EnterBtn.Position = UDim2.new(0.1, 0, 0.65, 0)
EnterBtn.BackgroundColor3 = Color3.fromRGB(120, 0, 220)
EnterBtn.Text = "LOGAR NO HUB"
EnterBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
EnterBtn.Parent = LoginFrame
Instance.new("UICorner", EnterBtn)

-- // INTERFACE PRINCIPAL //
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 620, 0, 420)
MainFrame.Position = UDim2.new(0.5, -310, 0.5, -210)
MainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
MainFrame.Visible = false
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame)
Instance.new("UIStroke", MainFrame).Color = Color3.fromRGB(200, 0, 0)

-- Barra Lateral
local SideBar = Instance.new("Frame")
SideBar.Size = UDim2.new(0, 80, 1, 0)
SideBar.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
SideBar.Parent = MainFrame
Instance.new("UICorner", SideBar)

local SideLayout = Instance.new("UIListLayout", SideBar)
SideLayout.HorizontalAlignment = "Center"
SideLayout.Padding = UDim.new(0, 10)

-- Container de Páginas
local PageContainer = Instance.new("Frame")
PageContainer.Size = UDim2.new(1, -90, 1, -20)
PageContainer.Position = UDim2.new(0, 90, 0, 10)
PageContainer.BackgroundTransparency = 1
PageContainer.Parent = MainFrame

local Pages = {}

local function CreatePage(name)
    local p = Instance.new("ScrollingFrame")
    p.Size = UDim2.new(1, 0, 1, 0)
    p.BackgroundTransparency = 1
    p.Visible = false
    p.ScrollBarThickness = 2
    p.Parent = PageContainer
    Instance.new("UIListLayout", p).Padding = UDim.new(0, 10)
    Pages[name] = p
    return p
end

-- // CRIAÇÃO DAS ABAS //
local aimPage = CreatePage("Aimbot")
local espPage = CreatePage("ESP")
local movPage = CreatePage("Movimentacao")
local bypassPage = CreatePage("Bypass")

-- // COMPONENTES DE UI //
local function AddToggle(parent, text)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 35)
    btn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    btn.Text = "  " .. text
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.TextXAlignment = "Left"
    btn.Parent = parent
    Instance.new("UICorner", btn)
    
    local box = Instance.new("Frame")
    box.Size = UDim2.new(0, 20, 0, 20)
    box.Position = UDim2.new(1, -30, 0.5, -10)
    box.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    box.Parent = btn
    Instance.new("UICorner", box)

    local state = false
    btn.MouseButton1Click:Connect(function()
        state = not state
        box.BackgroundColor3 = state and Color3.fromRGB(120, 0, 220) or Color3.fromRGB(40, 40, 45)
    end)
end

-- // ABA AIMBOT (SISTEMA DE ESQUELETO) //
local skeletonLabel = Instance.new("TextLabel")
skeletonLabel.Size = UDim2.new(1, 0, 0, 30)
skeletonLabel.Text = "--- TARGET PART (SKELETON) ---"
skeletonLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
skeletonLabel.BackgroundTransparency = 1
skeletonLabel.Parent = aimPage

AddToggle(aimPage, "Ativar Cabeça")
AddToggle(aimPage, "Ativar Pescoço")
AddToggle(aimPage, "Ativar Peito")
AddToggle(aimPage, "Ativar Pernas")
AddToggle(aimPage, "Ativar Pés")

-- // BOTÕES DA SIDEBAR //
local function AddTabBtn(icon, pageName)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 50, 0, 50)
    b.Text = icon
    b.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.Parent = SideBar
    Instance.new("UICorner", b)

    b.MouseButton1Click:Connect(function()
        for _, p in pairs(Pages) do p.Visible = false end
        Pages[pageName].Visible = true
    end)
end

AddTabBtn("🎯", "Aimbot")
AddTabBtn("👁️", "ESP")
AddTabBtn("👟", "Movimentacao")
AddTabBtn("🛡️", "Bypass")

-- // LÓGICA DE LOGIN //
EnterBtn.MouseButton1Click:Connect(function()
    local input = KeyInput.Text:upper()
    if input:find("KEY%-DIARIA") or input:find("KEY%-SEMANAL") or input:find("KEY%-MENSAL") or input:find("KEY%-LAFTIME") then
        LoggedIn = true
        LoginFrame:Destroy()
        MainFrame.Visible = true
        Pages["Aimbot"].Visible = true
    end
end)

-- // TECLA K (TOMATE) //
local TomateBall = Instance.new("TextButton")
TomateBall.Size = UDim2.new(0, 60, 0, 60)
TomateBall.Position = UDim2.new(0.5, -30, 0.5, -30)
TomateBall.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
TomateBall.Text = "🍅"
TomateBall.Visible = false
TomateBall.Parent = ScreenGui
Instance.new("UICorner", TomateBall).CornerRadius = UDim.new(1,0)

local minimized = false
UserInputService.InputBegan:Connect(function(i, gpe)
    if not gpe and i.KeyCode == Enum.KeyCode.K and LoggedIn then
        minimized = not minimized
        MainFrame.Visible = not minimized
        TomateBall.Visible = minimized
    end
end)

MakeDraggable(MainFrame)
MakeDraggable(LoginFrame)
MakeDraggable(TomateBall)
