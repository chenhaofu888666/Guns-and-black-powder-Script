-- ai做的脚本页面
local ui = script.Parent
ui.Name = "StitchedScriptWindow"
ui.ResetOnSpawn = false

-- 获取当前玩家信息
local player = game.Players.LocalPlayer
local userId = player.UserId
local userName = player.Name

-- 窗口状态变量
local isMinimized = false
local originalSize = UDim2.new(0.5, 0, 0.8, 0)
local minimizedSize = UDim2.new(0, 100, 0, 30)

-- 主窗口
local window = Instance.new("Frame")
window.Name = "MainWindow"
window.Size = originalSize
window.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
window.BorderSizePixel = 1
window.BorderColor3 = Color3.new(0.3, 0.3, 0.3)
window.Parent = ui

-- 标题栏
local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 30)
titleBar.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
titleBar.Parent = window

-- 标题文字
local titleLabel = Instance.new("TextLabel")
titleLabel.Text = "缝合脚本"
titleLabel.Size = UDim2.new(1, 0, 1, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.TextColor3 = Color3.new(1, 1, 1)
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.AnchorPoint = Vector2.new(0, 0.5)
titleLabel.Position = UDim2.new(0.02, 0, 0.5, 0)
titleLabel.Parent = titleBar

-- 最小化按钮
local minBtn = Instance.new("TextButton")
minBtn.Name = "MinButton"
minBtn.Text = "−"
minBtn.Size = UDim2.new(0, 30, 0, 30)
minBtn.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
minBtn.TextColor3 = Color3.new(1, 1, 1)
minBtn.AnchorPoint = Vector2.new(1, 0)
minBtn.Position = UDim2.new(1, -1, 0, 0)
minBtn.Parent = titleBar

-- 缩小态按钮
local openBtn = Instance.new("TextButton")
openBtn.Name = "OpenScriptButton"
openBtn.Text = "打开脚本"
openBtn.Size = minimizedSize
openBtn.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
openBtn.TextColor3 = Color3.new(1, 1, 1)
openBtn.Font = Enum.Font.SourceSansBold
openBtn.Visible = false
openBtn.AnchorPoint = Vector2.new(0, 0)
openBtn.Position = UDim2.new(0.8, 0, 0.8, 0)
openBtn.Parent = ui

-- 左侧按钮面板
local leftPanel = Instance.new("Frame")
leftPanel.Name = "LeftPanel"
leftPanel.Size = UDim2.new(0, 80, 1, 0)
leftPanel.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
leftPanel.BorderSizePixel = 0
leftPanel.Parent = window

local gbButton = Instance.new("TextButton")
gbButton.Name = "GBScriptButton"
gbButton.Text = "gb脚本"
gbButton.Size = UDim2.new(1, 0, 0, 60)
gbButton.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
gbButton.TextColor3 = Color3.new(1, 1, 1)
gbButton.Parent = leftPanel

-- 右侧功能区
local rightPanel = Instance.new("Frame")
rightPanel.Name = "RightPanel"
rightPanel.Size = UDim2.new(1, -80, 1, 0)
rightPanel.BackgroundColor3 = Color3.new(0.15, 0.15, 0.15)
rightPanel.BorderSizePixel = 0
rightPanel.Visible = false
rightPanel.Parent = window

local qingfengButton = Instance.new("TextButton")
qingfengButton.Name = "QingfengButton"
qingfengButton.Text = "清风明月"
qingfengButton.Size = UDim2.new(0, 200, 0, 50)
qingfengButton.BackgroundColor3 = Color3.new(0.4, 0.4, 0.4)
qingfengButton.TextColor3 = Color3.new(1, 1, 1)
qingfengButton.AnchorPoint = Vector2.new(0.5, 0)
qingfengButton.Position = UDim2.new(0.5, 0, 0.1, 0)
qingfengButton.Visible = false
qingfengButton.Parent = rightPanel

-- 玩家信息容器
local infoContainer = Instance.new("Frame")
infoContainer.Name = "PlayerInfo"
infoContainer.Size = UDim2.new(0, 150, 0, 50)
infoContainer.BackgroundTransparency = 1
infoContainer.AnchorPoint = Vector2.new(0, 1)
infoContainer.Position = UDim2.new(0.02, 0, 1, -2)
infoContainer.Parent = window

-- 玩家头像
local avatarLabel = Instance.new("ImageLabel")
avatarLabel.Name = "Avatar"
avatarLabel.Size = UDim2.new(0, 40, 0, 40)
avatarLabel.BackgroundTransparency = 1
avatarLabel.ScaleType = Enum.ScaleType.Stretch
avatarLabel.AnchorPoint = Vector2.new(0, 1)
avatarLabel.Position = UDim2.new(0, 0, 1, 0)
avatarLabel.Parent = infoContainer

-- 用户名显示
local nameLabel = Instance.new("TextLabel")
nameLabel.Name = "Name"
nameLabel.Text = userName
nameLabel.Size = UDim2.new(1, -40, 0, 25)
nameLabel.BackgroundTransparency = 1
nameLabel.Font = Enum.Font.SourceSansBold
nameLabel.TextColor3 = Color3.new(1, 1, 1)
nameLabel.TextSize = 14
nameLabel.AnchorPoint = Vector2.new(0, 1)
nameLabel.Position = UDim2.new(0.05, 0, 1, -25)
nameLabel.Parent = infoContainer

-- 用户ID显示
local idLabel = Instance.new("TextLabel")
idLabel.Name = "UserId"
idLabel.Text = "ID: " .. userId
idLabel.Size = UDim2.new(1, -40, 0, 25)
idLabel.BackgroundTransparency = 1
idLabel.Font = Enum.Font.SourceSans
idLabel.TextColor3 = Color3.new(0.7, 0.7, 0.7)
idLabel.TextSize = 12
idLabel.AnchorPoint = Vector2.new(0, 1)
idLabel.Position = UDim2.new(0.05, 0, 1, 0)
idLabel.Parent = infoContainer

-- 加载玩家头像
local http = game:GetService("HttpService")
local function loadAvatar(userId)
    local url = string.format(
        "https://thumbnails.roblox.com/v1/users/avatar?userIds=%d&size=48x48&format=Png&isCircular=true",
        userId
    )
    
    local success, result = pcall(function()
        return http:GetAsync(url)
    end)
    
    if success then
        local data = http:JSONDecode(result)
        if data and data.data and data.data[1].imageUrl then
            avatarLabel.Image = data.data[1].imageUrl
        else
            warn("无法获取头像")
        end
    else
        warn("头像请求失败:", result)
    end
end

-- 初始化头像加载
loadAvatar(userId)

-- 窗口拖动功能
local isDragging = false
local dragStart = Vector2.new()
titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        isDragging = true
        dragStart = input.Position - window.Position.Offset
    end
end)
titleBar.InputChanged:Connect(function(input)
    if isDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        window.Position = UDim2.new(0, input.Position.X - dragStart.X, 0, input.Position.Y - dragStart.Y)
    end
end)
titleBar.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        isDragging = false
    end
end)

-- 最小化按钮拖动功能
local isDraggingMinimized = false
local dragStartMinimized = Vector2.new()
openBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        isDraggingMinimized = true
        dragStartMinimized = input.Position - openBtn.Position.Offset
    end
end)
openBtn.InputChanged:Connect(function(input)
    if isDraggingMinimized and input.UserInputType == Enum.UserInputType.MouseMovement then
        openBtn.Position = UDim2.new(0, input.Position.X - dragStartMinimized.X, 0, input.Position.Y - dragStartMinimized.Y)
    end
end)
openBtn.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        isDraggingMinimized = false
    end
end)

-- 最小化/打开切换
local function toggleMinimize()
    isMinimized = not isMinimized
    if isMinimized then
        window.Visible = false
        openBtn.Visible = true
    else
        window.Visible = true
        openBtn.Visible = false
        window.Size = originalSize
    end
end

minBtn.MouseButton1Click:Connect(toggleMinimize)
openBtn.MouseButton1Click:Connect(toggleMinimize)

-- 功能区显示逻辑
gbButton.MouseButton1Click:Connect(function()
    rightPanel.Visible = not rightPanel.Visible
    qingfengButton.Visible = rightPanel.Visible
end)

-- 加载脚本逻辑
qingfengButton.MouseButton1Click:Connect(function()
    local url = "https://pastebin.com/raw/99c3q56C"
    pcall(function()
        local content = http:GetAsync(url)
        loadstring(content)()
    end)
end)
