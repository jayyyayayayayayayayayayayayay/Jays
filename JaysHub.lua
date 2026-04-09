--Made By Jay

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

-- Variables
local flySpeed = 100
local flyEnabled = false
local noclipEnabled = false
local lockEnabled = false
local lockedCFrame = CFrame.new()
local savedSlots = {nil, nil, nil, nil}
local selectedSlot = 1

local AutoMineActive = false
local AutoCollect = false

local selectedWorld = "Easter World"

local worldCFrames = {
    ["Easter World"] = CFrame.new(-462, 1317.28687, 1494, -3.10111976e-14, -8.45727044e-09, -1, -1.99670342e-08, 1, -8.45727044e-09, 1, 1.99670342e-08, -3.11800621e-14),
    ["Spawn"] = CFrame.new(-269, 4.41983604, 1, -3.72252651e-14, -4.84876459e-08, -1, -1.1446695e-07, 1, -4.84876459e-08, 1, 1.1446695e-07, -4.27754993e-14),
    ["Farm"] = CFrame.new(-79, 4.3957181, -9, -7.90412268e-15, -4.94597385e-09, -1, -1.16754526e-08, 1, -4.94597385e-09, 1, 1.16754526e-08, -7.96186915e-15),
    ["Desert"] = CFrame.new(193.126999, 4.47770977, -7.0999999, -1.76127779e-14, 1.8948807e-08, -1, 4.47283917e-08, 1, 1.8948807e-08, 1, -4.47283917e-08, -1.84603275e-14),
    ["Nuclear"] = CFrame.new(569, 4.30658627, 12, -2.15943528e-14, -4.58361349e-08, -1, -1.08186647e-07, 1, -4.58361349e-08, 1, 1.08186647e-07, -2.65532107e-14),
    ["Atlantis"] = CFrame.new(703.900024, 4.48376322, -204, 0.999897957, 1.94269791e-08, -0.0142858773, -1.8769942e-08, 1, 4.61261465e-08, 0.0142858773, -4.58532945e-08, 0.999897957),
    ["Kingdom"] = CFrame.new(810, 4.34232712, -438, 0.999897957, 2.75148118e-08, -0.0142858773, -2.65841074e-08, 1, 6.53385115e-08, 0.0142858773, -6.49520686e-08, 0.999897957),
    ["City"] = CFrame.new(1087, 4.50742912, -444, -6.39794521e-15, -3.94253199e-08, -1, -9.30769346e-08, 1, -3.94253199e-08, 1, 9.30769346e-08, -1.00675329e-14),
    ["Cave"] = CFrame.new(1453, -34.9159851, -585, -1.18243809e-14, -2.21646784e-10, -1, -5.23256105e-10, 1, -2.21646784e-10, 1, 5.23256105e-10, -1.18244969e-14),
    ["Volcano"] = CFrame.new(1763, -16.9358845, -484, -7.78676118e-15, 2.7796359e-08, -1, 6.56148487e-08, 1, 2.7796359e-08, 1, -6.56148487e-08, -9.61061539e-15),
    ["Heaven"] = CFrame.new(2042, 2.48661065, -496, -9.21504846e-15, -1.80734858e-08, -1, -4.26616573e-08, 1, -1.80734858e-08, 1, 4.26616573e-08, -9.98609324e-15),
    ["Magic"] = CFrame.new(2184, 2.51333737, -758, -1.02683305e-14, 2.14033875e-08, -1, 5.0518814e-08, 1, 2.14033875e-08, 1, -5.0518814e-08, -1.13496045e-14),
    ["Circus"] = CFrame.new(2207, 2.94024611, -1007, -8.52700445e-15, 8.40630143e-09, -1, 1.98406802e-08, 1, 8.40630143e-09, 1, -1.98406802e-08, -8.69379116e-15),
    ["Jungle"] = CFrame.new(2193, 3.07794785, -1265, -9.51949328e-15, 3.23865486e-08, -1, 7.64335013e-08, 1, 3.23865486e-08, 1, -7.64335013e-08, -1.19949106e-14),
    ["Steampunk"] = CFrame.new(2365, 3.07792854, -1437, -3.01548269e-14, -1.85392768e-08, -1, -4.37499139e-08, 1, -1.85392768e-08, 1, 4.37499139e-08, -3.09659186e-14),
    ["Sakura"] = CFrame.new(2740, 3.35462594, -1402, -7.34093301e-15, 6.88193769e-09, -1, 1.62392535e-08, 1, 6.88193769e-09, 1, -1.62392535e-08, -7.45269054e-15),
    ["Lab"] = CFrame.new(3057, 3.45085192, -1457, -4.98201571e-15, -1.37240574e-08, -1, -3.23832801e-08, 1, -1.37240574e-08, 1, 3.23832801e-08, -5.42644585e-15),

    -- Space & Skylands (full list)
    ["Moon"] = CFrame.new(-3141, 55.6509933, 2482, -1.10406821e-13, -3.39628841e-08, -1, -7.93239394e-08, 1, -3.39628841e-08, 1, 7.93239394e-08, -1.13100887e-13),
    ["Alien"] = CFrame.new(-3380, 55.6722984, 2484, -7.96144309e-15, 2.50612509e-08, -1, 5.85301088e-08, 1, 2.50612509e-08, 1, -5.85301088e-08, -9.42828054e-15),
    ["Tech City"] = CFrame.new(-3669, 56.2539139, 2479, 0.999984622, 1.85418827e-08, -0.00554581685, -1.83014706e-08, 1, 4.34009237e-08, 0.00554581685, -4.32987619e-08, 0.999984622),
    ["Nebula Forest"] = CFrame.new(-4035, 55.9276161, 2449, 0.999984622, -2.63262354e-08, -0.00554581685, 2.59849156e-08, 1, -6.16176763e-08, 0.00554581685, 6.1472619e-08, 0.999984622),
    ["Void"] = CFrame.new(-4395, 56.2438431, 2449, 0.999984622, 1.33630174e-08, -0.00554581685, -1.31897746e-08, 1, 3.12750359e-08, 0.00554581685, -3.12014059e-08, 0.999984622),
    ["SpaceShip"] = CFrame.new(-5118, -182.10463, 2570, 0.999984622, -9.60740998e-09, -0.00554581685, 9.48286338e-09, 1, -2.24841177e-08, 0.00554581685, 2.24311822e-08, 0.999984622),
    ["Space Warzone"] = CFrame.new(-5701, -76.9998245, 2165, 0.999984622, -2.45922873e-08, -0.00554581685, 2.42735005e-08, 1, -5.75497587e-08, 0.00554581685, 5.74142547e-08, 0.999984622),
    ["Comet"] = CFrame.new(-5938, -76.962204, 2150, 0.999984622, 5.63406921e-09, -0.00554581685, -5.56103652e-09, 1, 1.31843478e-08, 0.00554581685, -1.31533042e-08, 0.999984622),
    ["Starfactory"] = CFrame.new(-6200, -76.954834, 2137, 0.999984622, -3.01563681e-08, -0.00554581685, 2.97654896e-08, 1, -7.05640701e-08, 0.00554581685, 7.03979097e-08, 0.999984622),
    ["Glacier Moon"] = CFrame.new(-6464, -76.8169632, 2113, 0.999984622, -4.13792129e-08, -0.00554581685, 4.08428953e-08, 1, -9.68195906e-08, 0.00554581685, 9.65915916e-08, 0.999984622),
    ["Mars Colony"] = CFrame.new(-6718, -76.962204, 2090, 0.999984622, -5.79740744e-09, -0.00554581685, 5.72227021e-09, 1, -1.3564331e-08, 0.00554581685, 1.35323877e-08, 0.999984622),
    ["Starfall Valley"] = CFrame.new(-7021, -76.7374268, 2072, 0.999984622, -2.38739535e-08, -0.00554581685, 2.35645405e-08, 1, -5.58572495e-08, 0.00554581685, 5.57257067e-08, 0.999984622),
    ["Blackhole"] = CFrame.new(-7283, -77.2104797, 2062, 0.999984622, 1.60430103e-09, -0.00554581685, -1.58350988e-09, 1, 3.75336873e-09, 0.00554581685, -3.74452913e-09, 0.999984622),

    ["Skylands"] = CFrame.new(-2665, 9901.90137, -3195, 0.999984622, 3.45579232e-09, -0.00554581685, -3.67226471e-09, 1, -3.90232948e-08, 0.00554581685, 3.90430586e-08, 0.999984622),
    ["Sky Garden"] = CFrame.new(-4974, 9902.16699, -3174, 0.999984622, 3.49111247e-08, -0.00554581685, -3.4458683e-08, 1, 8.16780599e-08, 0.00554581685, -8.14857017e-08, 0.999984622),
    ["Cloudy World"] = CFrame.new(-4977, 9901.87305, -463, 0.999984622, 3.47586671e-08, -0.00554581685, -3.4308222e-08, 1, 8.13173102e-08, 0.00554581685, -8.11257905e-08, 0.999984622),
    ["Ashwind Realm"] = CFrame.new(-2665, 9901.90137, -3195, 0.999984622, 3.45579232e-09, -0.00554581685, -3.67226471e-09, 1, -3.90232948e-08, 0.00554581685, 3.90430586e-08, 0.999984622),
    ["Frozen Forest"] = CFrame.new(-6658, 9901.87305, -3199, 0.999984622, 7.39362775e-08, -0.00554581685, -7.35244967e-08, 1, 7.44545332e-08, 0.00554581685, -7.40456372e-08, 0.999984622),
    ["Ancient Ruins"] = CFrame.new(-1936, 9901.87305, -476, 0.999984622, -1.01902387e-07, -0.00554581685, 1.0169002e-07, 1, -3.85753509e-08, 0.00554581685, 3.80108034e-08, 0.999984622),
    ["Monochrome World"] = CFrame.new(-1926, 12408.1699, -377, 0.999984622, 6.31628865e-08, -0.00554581685, -6.303123e-08, 1, 2.39156446e-08, 0.00554581685, -2.35657165e-08, 0.999984622),
    ["Wild West"] = CFrame.new(-3356, 9901.8418, 106, 0.999984622, 7.50633333e-09, -0.00554581685, -7.60571606e-09, 1, -1.78990778e-08, 0.00554581685, 1.7940982e-08, 0.999984622),
    ["Bee World"] = CFrame.new(-3665, 9904.17285, -1104, 0.999984622, 2.96759906e-09, -0.00554581685, -3.00689473e-09, 1, -7.07726988e-09, 0.00554581685, 7.09383663e-09, 0.999984622),
    ["Neon World"] = CFrame.new(-4778, 12208.5059, 1147, 0.999984622, -2.64047788e-08, -0.00554581685, 2.67544582e-08, 1, 6.29785504e-08, 0.00554581685, -6.31259596e-08, 0.999984622),
    ["Thunder Isles"] = CFrame.new(-5627, 11820.623, -1830, 0.999984622, 1.48798165e-08, -0.00554581685, -1.5076898e-08, 1, -3.54950203e-08, 0.00554581685, 3.55780898e-08, 0.999984622),
}

local hiddenEggCFrames = {
    ["Hidden Easter Egg"] = CFrame.new(-122.547623, 1317.04541, 1538.46765, -0.147464514, 9.53098152e-08, -0.989067376, -6.39125863e-10, 1, 9.64586064e-08, 0.989067376, 1.48563597e-08, -0.147464514),
    ["Sewer Egg"] = CFrame.new(1374.29602, -18.6268482, -319.376862, 0.910829484, -1.720014e-08, -0.412782788, 6.23617158e-09, 1, -2.79082659e-08, 0.412782788, 2.28454873e-08, 0.910829484),
}

local function lookAt(targetPos)
    camera.CFrame = CFrame.new(camera.CFrame.Position, targetPos)
end

local function setBodyInvisible(state)
    local char = player.Character
    if not char then return end
    for _, v in pairs(char:GetDescendants()) do
        if v:IsA("BasePart") and v.Name ~= "HumanoidRootPart" then
            v.Transparency = state and 1 or 0
        elseif v:IsA("Decal") then
            v.Transparency = state and 1 or 0
        end
    end
    for _, acc in pairs(char:GetChildren()) do
        if acc:IsA("Accessory") then
            for _, part in pairs(acc:GetDescendants()) do
                if part:IsA("BasePart") then part.Transparency = state and 1 or 0 end
            end
        end
    end
end

local anchorConnection
local function updateAnchor()
    if lockEnabled then
        local char = player.Character
        if char then
            local root = char:FindFirstChild("HumanoidRootPart")
            if root then
                root.CFrame = lockedCFrame
                root.AssemblyLinearVelocity = Vector3.new(0,0,0)
                root.AssemblyAngularVelocity = Vector3.new(0,0,0)
                root.CanCollide = false
            end
        end
    end
end

local function stopAnchor()
    if anchorConnection then anchorConnection:Disconnect() anchorConnection = nil end
    local char = player.Character
    if char then
        local root = char:FindFirstChild("HumanoidRootPart")
        if root then root.CanCollide = true end
    end
end

local flyConnection, flyBodyVelocity, flyBodyGyro
local noclipConnection

local function beginFly()
    if flyConnection then flyConnection:Disconnect() flyConnection = nil end
    if flyBodyVelocity then flyBodyVelocity:Destroy() flyBodyVelocity = nil end
    if flyBodyGyro then flyBodyGyro:Destroy() flyBodyGyro = nil end

    local character = player.Character
    if not character or not character:FindFirstChild("HumanoidRootPart") then return end

    local root = character.HumanoidRootPart
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if humanoid then humanoid.PlatformStand = true end

    flyBodyVelocity = Instance.new("BodyVelocity")
    flyBodyVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
    flyBodyVelocity.Velocity = Vector3.new()
    flyBodyVelocity.Parent = root

    flyBodyGyro = Instance.new("BodyGyro")
    flyBodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
    flyBodyGyro.P = 10000
    flyBodyGyro.Parent = root

    flyEnabled = true

    flyConnection = RunService.RenderStepped:Connect(function()
        if not flyEnabled then return end
        local moveDir = Vector3.new(0,0,0)
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir += camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir -= camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir -= camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir += camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir += Vector3.new(0,1,0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then moveDir -= Vector3.new(0,1,0) end

        if moveDir.Magnitude > 0 then moveDir = moveDir.Unit * flySpeed end

        flyBodyVelocity.Velocity = moveDir
        flyBodyGyro.CFrame = camera.CFrame
    end)
end

local function endFly()
    flyEnabled = false
    if flyConnection then flyConnection:Disconnect() flyConnection = nil end
    if flyBodyVelocity then flyBodyVelocity:Destroy() flyBodyVelocity = nil end
    if flyBodyGyro then flyBodyGyro:Destroy() flyBodyGyro = nil end

    local character = player.Character
    if character then
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then humanoid.PlatformStand = false end
    end
end

-- AUTO MINE
task.spawn(function()
    local MineOreEvent = ReplicatedStorage:FindFirstChild("MineOreEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
    MineOreEvent.Name = "MineOreEvent"

    while true do
        if AutoMineActive then
            local char = player.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root then
                local nearestOre, nearestPart
                local bestDist = math.huge

                for _, obj in pairs(Workspace:GetDescendants()) do
                    if obj:IsA("Model") and string.find(string.lower(obj.Name), "ore") then
                        local part = obj:FindFirstChildWhichIsA("BasePart")
                        if part then
                            local d = (root.Position - part.Position).Magnitude
                            if d < bestDist then
                                bestDist = d
                                nearestOre = obj
                                nearestPart = part
                            end
                        end
                    end
                end

                if nearestOre and nearestPart then
                    local orePos = nearestPart.Position
                    root.CFrame = CFrame.new(orePos + Vector3.new(0, 12, 0))

                    setBodyInvisible(true)

                    local phase = 1
                    local phaseStart = tick()

                    while nearestOre and nearestOre.Parent and AutoMineActive do
                        local now = tick()
                        if now - phaseStart >= 1 then
                            phase = phase + 1
                            if phase > 3 then phase = 1 end
                            phaseStart = now
                        end

                        if phase == 1 then
                            lookAt(orePos + Vector3.new(0, 25, 8))
                        elseif phase == 2 then
                            lookAt(orePos + Vector3.new(0, 0, 10))
                        elseif phase == 3 then
                            lookAt(orePos + Vector3.new(0, -18, 8))
                        end

                        local screenPoint = camera:WorldToViewportPoint(orePos)
                        VirtualInputManager:SendMouseMoveEvent(screenPoint.X, screenPoint.Y, game)
                        task.wait(0.05)

                        VirtualInputManager:SendMouseButtonEvent(screenPoint.X, screenPoint.Y, 0, true, game, 1)
                        task.wait(0.05)
                        VirtualInputManager:SendMouseButtonEvent(screenPoint.X, screenPoint.Y, 0, false, game, 1)

                        pcall(function() MineOreEvent:FireServer(nearestOre) end)

                        task.wait(0.1)
                    end

                    setBodyInvisible(false)
                end
            end
        else
            setBodyInvisible(false)
        end
        task.wait(0.3)
    end
end)

-- AUTO CHEST 
task.spawn(function()
    while true do
        if AutoCollect then
            local char = player.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root then
                local chests = {}
                for _, obj in ipairs(Workspace:GetDescendants()) do
                    if obj:IsA("Model") and obj.Name == "MiniChest" then
                        local posPart = obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChildWhichIsA("BasePart", true)
                        if posPart then table.insert(chests, {pos = posPart.Position}) end
                    end
                end

                table.sort(chests, function(a,b) return (root.Position - a.pos).Magnitude < (root.Position - b.pos).Magnitude end)

                if #chests > 0 then
                    local chestPos = chests[1].pos
                    root.CFrame = CFrame.new(chestPos + Vector3.new(0,3,0))
                    lookAt(chestPos)

                    task.wait(0.8)
                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
                    task.wait(4.5)
                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)

                    task.wait(0.5)
                    for i = 0, 7 do
                        local angle = i * (math.pi * 2 / 8)
                        local offset = Vector3.new(math.cos(angle)*4.5, 2, math.sin(angle)*4.5)
                        root.CFrame = CFrame.new(chestPos + offset)
                        task.wait(0.28)
                    end
                end
            end
        end
        task.wait(0.4)
    end
end)

-- = UI =
local Window = Rayfield:CreateWindow({
    Name = "Jay's Hub",
    LoadingTitle = "Jay's Hub",
    LoadingSubtitle = "Rebirth Champions Autofarm",
    ConfigurationSaving = {Enabled = true, FolderName = "JaysHubConfigs", FileName = "MainSettings"}
})

local AutofarmTab = Window:CreateTab("Autofarm")
AutofarmTab:CreateSection("Auto Farm Features")
AutofarmTab:CreateToggle({Name = "Auto Mine", CurrentValue = false, Callback = function(v) AutoMineActive = v end})
AutofarmTab:CreateToggle({Name = "Auto Chest", CurrentValue = false, Callback = function(v) AutoCollect = v end})

local BypassTab = Window:CreateTab("World Bypasser")

BypassTab:CreateSection("Anti-Cheat Bypass")
BypassTab:CreateToggle({
    Name = "Anchor Body",
    CurrentValue = false,
    Callback = function(Value)
        lockEnabled = Value
        if Value then
            local char = player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                lockedCFrame = char.HumanoidRootPart.CFrame
            end
            if anchorConnection then anchorConnection:Disconnect() end
            anchorConnection = RunService.Stepped:Connect(updateAnchor)
        else
            stopAnchor()
        end
    end
})
BypassTab:CreateLabel("Anchor ur body whilst doing eggs to prevent anti cheat")

BypassTab:CreateSection("World Teleports")
BypassTab:CreateDropdown({
    Name = "Select World",
    Options = {
        "Easter World","Spawn","Farm","Desert","Nuclear","Atlantis","Kingdom","City","Cave","Volcano",
        "Heaven","Magic","Circus","Jungle","Steampunk","Sakura","Lab",
        "Moon","Alien","Tech City","Nebula Forest","Void","SpaceShip","Space Warzone","Comet","Starfactory",
        "Glacier Moon","Mars Colony","Starfall Valley","Blackhole",
        "Skylands","Sky Garden","Cloudy World","Ashwind Realm","Frozen Forest","Ancient Ruins",
        "Monochrome World","Wild West","Bee World","Neon World","Thunder Isles"
    },
    CurrentOption = {"Easter World"},
    Callback = function(Option)
        selectedWorld = Option[1]
    end
})

BypassTab:CreateButton({
    Name = "Teleport to Selected World",
    Callback = function()
        if worldCFrames[selectedWorld] then
            local char = player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                char.HumanoidRootPart.CFrame = worldCFrames[selectedWorld]
                Rayfield:Notify({Title = "Teleported", Content = selectedWorld, Duration = 3})
            end
        else
            Rayfield:Notify({Title = "Error", Content = "CFrame not found for " .. selectedWorld, Duration = 3})
        end
    end
})

BypassTab:CreateSection("Hidden Eggs")
for eggName, eggCFrame in pairs(hiddenEggCFrames) do
    BypassTab:CreateButton({
        Name = "Teleport to " .. eggName,
        Callback = function()
            local char = player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                char.HumanoidRootPart.CFrame = eggCFrame
                Rayfield:Notify({Title = "Egg Teleported!", Content = eggName, Duration = 4})
            end
        end
    })
end

-- Position,Slots Tab
local PositionTab = Window:CreateTab("Position & Slots")
PositionTab:CreateButton({
    Name = "Get My CFrame + Copy to Clipboard",
    Callback = function()
        local character = player.Character
        if character and character:FindFirstChild("HumanoidRootPart") then
            setclipboard(tostring(character.HumanoidRootPart.CFrame))
            Rayfield:Notify({Title = "Copied!", Content = "CFrame copied to clipboard!", Duration = 4})
        end
    end
})

PositionTab:CreateSection("Saved CFrame Slots")
PositionTab:CreateDropdown({
    Name = "Selected Slot",
    Options = {"Slot 1", "Slot 2",
