loadstring(game:HttpGet("https://pastefy.app/xZzPjd1q/raw"))()
local player = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

-- DRAG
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

-- GUI
local gui = Instance.new("ScreenGui", player.PlayerGui)

-- MAIN
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,160,0,60)
main.Position = UDim2.new(0.5,-80,0.5,-30)
main.BackgroundColor3 = Color3.fromRGB(20,20,25)
Instance.new("UICorner", main)
drag(main)

local btn = Instance.new("TextButton", main)
btn.Size = UDim2.new(1,0,1,0)
btn.Text = "Fake Trade"
btn.BackgroundTransparency = 1
btn.TextColor3 = Color3.new(1,1,1)
btn.Font = Enum.Font.GothamBold
btn.TextSize = 16

-- MENU
local menu

btn.MouseButton1Click:Connect(function()
 if menu then return end

 menu = Instance.new("Frame", gui)
 menu.Size = UDim2.new(0,280,0,260) -- 🔥 PLUS GRAND
 menu.Position = UDim2.new(0.5,-140,0.5,-130)
 menu.BackgroundColor3 = Color3.fromRGB(25,25,30)
 Instance.new("UICorner", menu)
 drag(menu)

 local dropdown = Instance.new("TextButton", menu)
 dropdown.Size = UDim2.new(0.8,0,0,40)
 dropdown.Position = UDim2.new(0.1,0,0.1,0)
 dropdown.Text = "Select brainrot"
 dropdown.TextColor3 = Color3.fromRGB(150,150,150)
 dropdown.BackgroundColor3 = Color3.fromRGB(50,50,60)
 Instance.new("UICorner", dropdown)

 local activate = Instance.new("TextButton", menu)
 activate.Size = UDim2.new(0.8,0,0,40)
 activate.Position = UDim2.new(0.1,0,0.75,0)
 activate.Text = "Activate"
 activate.BackgroundColor3 = Color3.fromRGB(80,80,80)
 activate.Active = false
 Instance.new("UICorner", activate)

 local selected = nil
 local open = false
 local options = {}

 local choices = {
  "Meowl",
  "Skibidi Toilet",
  "Strawberry Elephant"
 }

 dropdown.MouseButton1Click:Connect(function()
  open = not open

  if open then
   local y = 0.3
   for _, name in ipairs(choices) do
    local opt = Instance.new("TextButton", menu)
    opt.Size = UDim2.new(0.8,0,0,35)
    opt.Position = UDim2.new(0.1,0,0,y)
    opt.Text = name
    opt.BackgroundColor3 = Color3.fromRGB(60,60,70)
    opt.TextColor3 = Color3.new(1,1,1)
    Instance.new("UICorner", opt)

    opt.MouseButton1Click:Connect(function()
     selected = name
     dropdown.Text = name

     for _, v in pairs(options) do v:Destroy() end
     options = {}
     open = false

     activate.BackgroundColor3 = Color3.fromRGB(0,200,0)
     activate.Active = true
    end)

    table.insert(options, opt)
    y += 0.15 -- 🔥 ESPACEMENT FIX
   end
  else
   for _, v in pairs(options) do v:Destroy() end
   options = {}
  end
 end)

 activate.MouseButton1Click:Connect(function()
  if not selected then return end

  gui:Destroy()
 end)
end)
