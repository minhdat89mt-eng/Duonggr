-- [[ CUSTOM GUI MENU: DUONGR ]] --

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local ProfileFrame = Instance.new("Frame")
local AvatarBox = Instance.new("Frame") -- Đổi từ ImageLabel sang Frame để hiện màu trắng
local NameLabel = Instance.new("TextLabel")
local SpeedGrid = Instance.new("ScrollingFrame")
local UIGridLayout = Instance.new("UIGridLayout")
local Title = Instance.new("TextLabel")

-- Thiết lập ScreenGui
ScreenGui.Parent = game.CoreGui
ScreenGui.Name = "DuongrMenu"

-- Thiết lập Khung chính
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
MainFrame.Position = UDim2.new(0.3, 0, 0.2, 0)
MainFrame.Size = UDim2.new(0, 300, 0, 450)
MainFrame.Active = true
MainFrame.Draggable = true -- Có thể cầm chuột kéo Menu

-- 1. PHẦN AVATAR MÀU TRẮNG & TÊN "Duongr"
ProfileFrame.Parent = MainFrame
ProfileFrame.Size = UDim2.new(1, 0, 0, 100)
ProfileFrame.BackgroundTransparency = 1

AvatarBox.Parent = ProfileFrame
AvatarBox.Position = UDim2.new(0.05, 0, 0.1, 0)
AvatarBox.Size = UDim2.new(0, 80, 0, 80)
AvatarBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255) -- MÀU TRẮNG
AvatarBox.BorderSizePixel = 0

NameLabel.Parent = ProfileFrame
NameLabel.Position = UDim2.new(0.4, 0, 0.3, 0)
NameLabel.Size = UDim2.new(0.5, 0, 0.4, 0)
NameLabel.BackgroundTransparency = 1
NameLabel.Font = Enum.Font.GothamBold
NameLabel.Text = "Duongr" -- TÊN CỦA BẠN
NameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
NameLabel.TextSize = 22
NameLabel.TextXAlignment = Enum.TextXAlignment.Left

-- 2. PHẦN BẢNG TỐC ĐỘ (16 MỨC)
Title.Text = "CHỌN TỐC ĐỘ (Mặc định: 16)"
Title.Parent = MainFrame
Title.Position = UDim2.new(0, 0, 0.25, 0)
Title.Size = UDim2.new(1, 0, 0, 30)
Title.TextColor3 = Color3.fromRGB(255, 255, 0)
Title.BackgroundTransparency = 1

SpeedGrid.Parent = MainFrame
SpeedGrid.Position = UDim2.new(0.05, 0, 0.35, 0)
SpeedGrid.Size = UDim2.new(0.9, 0, 0.6, 0)
SpeedGrid.BackgroundTransparency = 1
SpeedGrid.CanvasSize = UDim2.new(0, 0, 1.5, 0)
SpeedGrid.ScrollBarThickness = 5

UIGridLayout.Parent = SpeedGrid
UIGridLayout.CellPadding = UDim2.new(0, 10, 0, 10)
UIGridLayout.CellSize = UDim2.new(0, 60, 0, 40)

-- Tạo 16 nút tốc độ khác nhau
local speeds = {16, 20, 25, 30, 35, 40, 50, 60, 70, 80, 100, 150, 200, 250, 300, 500}

for _, speedValue in ipairs(speeds) do
    local SpeedBtn = Instance.new("TextButton")
    SpeedBtn.Parent = SpeedGrid
    SpeedBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    SpeedBtn.Text = tostring(speedValue)
    SpeedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    SpeedBtn.Font = Enum.Font.SourceSansBold
    SpeedBtn.TextSize = 16
    
    -- Xử lý khi bấm nút
    SpeedBtn.MouseButton1Click:Connect(function()
        local char = game.Players.LocalPlayer.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.WalkSpeed = speedValue
        end
    end)
end
