local correctKey = "TRX"

local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")
local player = game.Players.LocalPlayer

------------------------------------------------
-- 🌫️ Blur
local blur = Instance.new("BlurEffect", Lighting)
blur.Size = 0
TweenService:Create(blur, TweenInfo.new(0.5), {Size = 15}):Play()

------------------------------------------------
-- GUI
local ScreenGui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
ScreenGui.ResetOnSpawn = false

------------------------------------------------
-- 🌌 Domain
local Domain = Instance.new("Frame", ScreenGui)
Domain.Size = UDim2.new(1,0,1,0)
Domain.BackgroundColor3 = Color3.fromRGB(0,170,255)
Domain.BackgroundTransparency = 1

TweenService:Create(Domain, TweenInfo.new(0.2), {
	BackgroundTransparency = 0.5
}):Play()

task.delay(0.4, function()
	TweenService:Create(Domain, TweenInfo.new(0.5), {
		BackgroundTransparency = 1
	}):Play()
end)

------------------------------------------------
-- 🪟 Frame
local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0,360,0,220)
Frame.Position = UDim2.new(0.5,0,0.5,0)
Frame.AnchorPoint = Vector2.new(0.5,0.5)
Frame.BackgroundColor3 = Color3.fromRGB(18,18,18)
Frame.BorderSizePixel = 0

Instance.new("UICorner", Frame).CornerRadius = UDim.new(0,12)

------------------------------------------------
-- Title
local Title = Instance.new("TextLabel", Frame)
Title.Size = UDim2.new(1,0,0,70)
Title.BackgroundTransparency = 1
Title.Text = "المفتاح: TRX\nحقوق سيرفر TRX"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold

------------------------------------------------
-- TextBox
local TextBox = Instance.new("TextBox", Frame)
TextBox.Size = UDim2.new(0,280,0,45)
TextBox.Position = UDim2.new(0.5,-140,0.45,0)
TextBox.PlaceholderText = "المفتاح: TRX"
TextBox.Text = ""
TextBox.BackgroundColor3 = Color3.fromRGB(30,30,30)
TextBox.TextColor3 = Color3.fromRGB(255,255,255)
TextBox.TextScaled = true
TextBox.ClearTextOnFocus = false

Instance.new("UICorner", TextBox).CornerRadius = UDim.new(0,8)

task.wait(0.2)
TextBox:CaptureFocus()

------------------------------------------------
-- Button
local Button = Instance.new("TextButton", Frame)
Button.Size = UDim2.new(0,280,0,45)
Button.Position = UDim2.new(0.5,-140,0.75,0)
Button.Text = "Submit"
Button.BackgroundColor3 = Color3.fromRGB(40,40,40)
Button.TextColor3 = Color3.fromRGB(255,255,255)
Button.TextScaled = true

Instance.new("UICorner", Button).CornerRadius = UDim.new(0,8)

------------------------------------------------
-- Shake
local function shake(obj)
	local pos = obj.Position
	for i = 1,8 do
		obj.Position = pos + UDim2.new(0,6,0,0)
		task.wait(0.02)
		obj.Position = pos - UDim2.new(0,6,0,0)
		task.wait(0.02)
	end
	obj.Position = pos
end

------------------------------------------------
-- Loading + Script
local function showLoading()

	local LoadGui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
	LoadGui.ResetOnSpawn = false

	local FrameLoad = Instance.new("Frame", LoadGui)
	FrameLoad.Size = UDim2.new(0,300,0,90)
	FrameLoad.Position = UDim2.new(0.5,0,0.5,0)
	FrameLoad.AnchorPoint = Vector2.new(0.5,0.5)
	FrameLoad.BackgroundColor3 = Color3.fromRGB(25,25,25)

	Instance.new("UICorner", FrameLoad).CornerRadius = UDim.new(0,10)

	local BarBack = Instance.new("Frame", FrameLoad)
	BarBack.Size = UDim2.new(0.85,0,0,10)
	BarBack.Position = UDim2.new(0.5,0,0.7,0)
	BarBack.AnchorPoint = Vector2.new(0.5,0.5)
	BarBack.BackgroundColor3 = Color3.fromRGB(40,40,40)

	Instance.new("UICorner", BarBack).CornerRadius = UDim.new(1,0)

	local Bar = Instance.new("Frame", BarBack)
	Bar.Size = UDim2.new(0,0,1,0)
	Bar.BackgroundColor3 = Color3.fromRGB(0,170,255)

	Instance.new("UICorner", Bar).CornerRadius = UDim.new(1,0)

	for i = 1,100 do
		Bar.Size = UDim2.new(i/100,0,1,0)
		task.wait(0.02)
	end

	task.wait(0.3)
	LoadGui:Destroy()

	loadstring(game:HttpGet("https://raw.githubusercontent.com/gumanba/Scripts/main/KickaLuckyBlock"))()
end

------------------------------------------------
-- Check
local function check()

	if TextBox.Text == correctKey then
		ScreenGui:Destroy()
		TweenService:Create(blur, TweenInfo.new(0.5), {Size = 0}):Play()
		showLoading()
	else
		Button.Text = "Wrong"
		shake(Frame)
		task.wait(0.5)
		Button.Text = "Submit"
	end
end

Button.MouseButton1Click:Connect(check)

UserInputService.InputBegan:Connect(function(input, gpe)
	if not gpe and input.KeyCode == Enum.KeyCode.Return then
		check()
	end
end)
