local player = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

-- 🔄 DRAG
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

-- 🎨 hover
local function hover(btn)
 btn.MouseEnter:Connect(function()
  TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = btn.BackgroundColor3:Lerp(Color3.new(1,1,1),0.2)}):Play()
 end)
 btn.MouseLeave:Connect(function()
  TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = btn.BackgroundColor3}):Play()
 end)
end

-- 🌌 GUI
local gui = Instance.new("ScreenGui", player.PlayerGui)

-- 🧊 MAIN
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,160,0,60)
main.Position = UDim2.new(0.4,0,0.4,0)
main.BackgroundColor3 = Color3.fromRGB(20,20,25)
main.Size = UDim2.new(0,0,0,0)

Instance.new("UICorner", main)
drag(main)

-- animation ouverture
TweenService:Create(main, TweenInfo.new(0.3), {
 Size = UDim2.new(0,160,0,60)
}):Play()

-- glow animé
local stroke = Instance.new("UIStroke", main)
stroke.Thickness = 2
task.spawn(function()
 while main.Parent do
  stroke.Color = Color3.fromRGB(math.random(0,255),100,255)
  task.wait(0.5)
 end
end)

-- bouton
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
 menu.Size = UDim2.new(0,0,0,0)
 menu.Position = UDim2.new(0.45,0,0.4,0)
 menu.BackgroundColor3 = Color3.fromRGB(25,25,30)
 Instance.new("UICorner", menu)
 drag(menu)

 TweenService:Create(menu, TweenInfo.new(0.3), {
  Size = UDim2.new(0,270,0,210)
 }):Play()

 local stroke2 = Instance.new("UIStroke", menu)
 stroke2.Thickness = 2

 task.spawn(function()
  while menu.Parent do
   stroke2.Color = Color3.fromRGB(170,0,255):Lerp(Color3.fromRGB(0,170,255), math.random())
   task.wait(0.5)
  end
 end)

 -- dropdown
 local dropdown = Instance.new("TextButton", menu)
 dropdown.Size = UDim2.new(0.8,0,0,40)
 dropdown.Position = UDim2.new(0.1,0,0.15,0)
 dropdown.Text = "Select brainrot you want to see"
 dropdown.TextColor3 = Color3.fromRGB(150,150,150)
 dropdown.BackgroundColor3 = Color3.fromRGB(50,50,60)
 dropdown.Font = Enum.Font.Gotham
 dropdown.TextSize = 14
 Instance.new("UICorner", dropdown)
 hover(dropdown)

 local selected = nil
 local open = false
 local optionFrames = {}
 local choices = {"Meowl","Skibidi Toilet","Strawberry Elephant"}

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
    hover(opt)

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

 -- activate
 activate = Instance.new("TextButton", menu)
 activate.Size = UDim2.new(0.8,0,0,40)
 activate.Position = UDim2.new(0.1,0,0.75,0)
 activate.Text = "Activate"
 activate.BackgroundColor3 = Color3.fromRGB(80,80,80)
 activate.TextColor3 = Color3.new(1,1,1)
 activate.Font = Enum.Font.GothamBold
 activate.TextSize = 16
 activate.Active = false
 Instance.new("UICorner", activate)

 activate.MouseButton1Click:Connect(function()
  if not selected then return end

  TweenService:Create(menu, TweenInfo.new(0.2), {
   Size = UDim2.new(0,0,0,0)
  }):Play()

  task.wait(0.2)
  menu:Destroy()
  main:Destroy()

  local t = Instance.new("TextLabel", gui)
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
