local player = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

-- 🔄 DRAG FIX GLOBAL
local function drag(frame)
 local dragging, dragStart, startPos

 frame.InputBegan:Connect(function(i)
  if i.UserInputType == Enum.UserInputType.MouseButton1 then
   dragging = true
   dragStart = i.Position
   startPos = frame.Position
  end
 end)

 UIS.InputChanged:Connect(function(i)
  if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
   local delta = i.Position - dragStart
   frame.Position = UDim2.new(
    startPos.X.Scale,
    startPos.X.Offset + delta.X,
    startPos.Y.Scale,
    startPos.Y.Offset + delta.Y
   )
  end
 end)

 UIS.InputEnded:Connect(function(i)
  if i.UserInputType == Enum.UserInputType.MouseButton1 then
   dragging = false
  end
 end)
end

-- 🌌 GUI ROOT
local gui = Instance.new("ScreenGui")
gui.Name = "FakeTradeGUI"
gui.Parent = player.PlayerGui

-- 🧊 MAIN BUTTON
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,160,0,60)
main.Position = UDim2.new(0.5,-80,0.5,-30)
main.BackgroundColor3 = Color3.fromRGB(20,20,25)
Instance.new("UICorner", main)
drag(main)

local stroke = Instance.new("UIStroke", main)
stroke.Thickness = 2
stroke.Color = Color3.fromRGB(0,170,255)

local button = Instance.new("TextButton", main)
button.Size = UDim2.new(1,0,1,0)
button.Text = "Fake Trade"
button.BackgroundTransparency = 1
button.TextColor3 = Color3.new(1,1,1)
button.Font = Enum.Font.GothamBold
button.TextSize = 16

-- 📦 MENU
local menu

button.MouseButton1Click:Connect(function()
 if menu then return end

 menu = Instance.new("Frame", gui)
 menu.Size = UDim2.new(0,270,0,210)
 menu.Position = UDim2.new(0.5,-135,0.5,-100)
 menu.BackgroundColor3 = Color3.fromRGB(25,25,30)
 Instance.new("UICorner", menu)
 drag(menu)

 local stroke2 = Instance.new("UIStroke", menu)
 stroke2.Thickness = 2
 stroke2.Color = Color3.fromRGB(170,0,255)

 -- 🌀 DROPDOWN
 local dropdown = Instance.new("TextButton", menu)
 dropdown.Size = UDim2.new(0.8,0,0,40)
 dropdown.Position = UDim2.new(0.1,0,0.15,0)
 dropdown.Text = "Select brainrot you want to see"
 dropdown.TextColor3 = Color3.fromRGB(150,150,150)
 dropdown.BackgroundColor3 = Color3.fromRGB(50,50,60)
 dropdown.Font = Enum.Font.Gotham
 dropdown.TextSize = 14
 Instance.new("UICorner", dropdown)

 local selected = nil
 local open = false
 local optionFrames = {}

 -- ✅ FIX CHOICES
 local choices = {
  "Meowl",
  "Skibidi Toilet",
  "Strawberry Elephant"
 }

 -- 🔘 ACTIVATE BUTTON
 local activate = Instance.new("TextButton", menu)
 activate.Size = UDim2.new(0.8,0,0,40)
 activate.Position = UDim2.new(0.1,0,0.75,0)
 activate.Text = "Activate"
 activate.BackgroundColor3 = Color3.fromRGB(80,80,80)
 activate.TextColor3 = Color3.new(1,1,1)
 activate.Font = Enum.Font.GothamBold
 activate.TextSize = 16
 activate.Active = false
 Instance.new("UICorner", activate)

 dropdown.MouseButton1Click:Connect(function()
  open = not open

  if open then
   local y = 0.35
   for _, name in ipairs(choices) do
    local opt = Instance.new("TextButton", menu)
    opt.Size = UDim2.new(0.8,0,0,30)
    opt.Position = UDim2.new(0.1,0,0,y)
    opt.Text = name
    opt.BackgroundColor3 = Color3.fromRGB(60,60,70)
    opt.TextColor3 = Color3.new(1,1,1)
    opt.Font = Enum.Font.Gotham
    opt.TextSize = 14
    Instance.new("UICorner", opt)

    opt.MouseButton1Click:Connect(function()
     selected = name
     dropdown.Text = name
     dropdown.TextColor3 = Color3.new(1,1,1)

     for _, f in pairs(optionFrames) do f:Destroy() end
     optionFrames = {}
     open = false

     activate.BackgroundColor3 = Color3.fromRGB(0,200,0)
     activate.Active = true
    end)

    table.insert(optionFrames, opt)
    y += 0.15
   end
  else
   for _, f in pairs(optionFrames) do f:Destroy() end
   optionFrames = {}
  end
 end)

 -- 🔥 ACTIVATE CLICK
 activate.MouseButton1Click:Connect(function()
  if not selected then return end

  -- animation légère
  TweenService:Create(menu, TweenInfo.new(0.2), {
   Size = UDim2.new(0,0,0,0)
  }):Play()

  task.wait(0.2)

  -- ✅ SUPPRIME TOUT
  gui:Destroy()

  -- notif
  local t = Instance.new("TextLabel", player.PlayerGui)
  t.Size = UDim2.new(0,220,0,45)
  t.Position = UDim2.new(0.5,-110,0.8,0)
  t.BackgroundColor3 = Color3.fromRGB(20,20,20)
  t.Text = "Activated ✅ ("..selected..")"
  t.TextColor3 = Color3.new(1,1,1)
  t.TextScaled = true
  Instance.new("UICorner", t)

  task.delay(2,function()
   t:Destroy()
  end)
 end)
end)
