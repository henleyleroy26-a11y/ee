-- Ultra Unfair Super Ultra Unfair | by hunter
-- Uses Rayfield UI Library

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")

local player = Players.LocalPlayer
local playerGui = player.PlayerGui

local rerollFunc = ReplicatedStorage:WaitForChild("Reroll", 10)
local claimAbility = ReplicatedStorage:WaitForChild("ClaimAbility", 10)

-- State
local rerollCount = 0
local maxRerolls = 50
local isRunning = false
local rerollDelay = 0.6
local foundAbility = nil
local selectedAbilities = {}
local questRunning = false
local selectedQuest = "Cooking some crossovers"
local moneyRunning = false
local collectRadius = 100
local moveSpeed = 0.3
local gearAmount = 10
local matThreshold = 5

local allAbilities = {
    "Arachnid","Arbiter","Armor Suit","Aura Manipulation","Aura Siphoning",
    "Barrier","Bomber","Goku",
    "Channel Master","Chronobarrier","Confusion","Conjure: Disks","Conqueror",
    "Demon","Destroyer","Doom","Dragon","Duplication",
    "Energy Blades","Energy Discharge","Engineer","Explosion",
    "Festive","Fire Claws","Flash Forward","Gravity Manipulation",
    "Hallow","Healing","Hunter",
    "Ice","Illumination","Invisibility",
    "Juggernaut",
    "Lightning","Luck Manipulation",
    "Money Manipulation",
    "Needles","None",
    "Phantom","Phase Shift","Phoenix","Poison","Portal",
    "Regeneration","Rumble",
    "Saiyan","Science","Sorcerer","Soul Manipulation",
    "Space Manipulation","Speed","Spellcasting","Stone Skin","Strong Punch",
    "Temperature","Time Manipulation","Time Master","Tomeful","Tomeless",
    "Van Manipulation",
    "Warden","Web Heal",
}

local seen = {}
local uniqueAbilities = {}
for _,v in ipairs(allAbilities) do
    if not seen[v] then seen[v] = true table.insert(uniqueAbilities,v) end
end
table.sort(uniqueAbilities)
allAbilities = uniqueAbilities

-- ============ LOAD RAYFIELD ============

local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Window = Rayfield:CreateWindow({
    Name = "Super Ultra Unfair  |  by hunter",
    LoadingTitle = "Ultra Unfair GUI",
    LoadingSubtitle = "by hunter",
    Theme = "Default",
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = false,
    },
    Discord = {
        Enabled = false,
    },
    KeySystem = false,
})

local ThunderTab = Window:CreateTab("Autofarm", 4483362458)

ThunderTab:CreateSection("Auto Combat")
ThunderTab:CreateLabel("Keeps you positioned behind Thunderclap")

local player = game.Players.LocalPlayer

local running = false
local currentTarget

-- GET HRP
local function getHRP()
    local char = player.Character or player.CharacterAdded:Wait()
    return char:WaitForChild("HumanoidRootPart")
end

-- FIND ALIVE THUNDERCLAP
local function findThunderclap()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and obj.Name:lower() == "thunderclap" then
            local hum = obj:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                return obj
            end
        end
    end
end

-- ROOT
local function getRoot(model)
    return model and (model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart"))
end

-- POSITION BEHIND
local function positionBehind(model)
    local hrp = getHRP()
    local root = getRoot(model)
    if not root then return end

    local behindPos = root.Position - (root.CFrame.LookVector * 4)
    hrp.CFrame = CFrame.new(behindPos, root.Position)
end

-- BIND DEATH (THIS FIXES YOUR ISSUE)
local function bindDeath(model)
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum then return end

    hum.Died:Connect(function()
        if currentTarget == model then
            currentTarget = nil
        end
    end)
end

-- MAIN LOOP
local function loop()
    while running do

        -- acquire new target only if needed
        if not currentTarget then
            currentTarget = findThunderclap()

            if currentTarget then
                bindDeath(currentTarget)
            end
        end

        -- validate target
        if currentTarget then
            local hum = currentTarget:FindFirstChildOfClass("Humanoid")

            if not hum or hum.Health <= 0 then
                currentTarget = nil
            else
                positionBehind(currentTarget)
            end
        end

        task.wait(0.05)
    end
end

-- TOGGLE
ThunderTab:CreateToggle({
    Name = "Auto Behind Thunderclap",
    CurrentValue = false,
    Callback = function(state)
        running = state

        if running then
            task.spawn(loop)
        end
    end,
})

local function findTarget()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and obj.Name:lower() == TARGET_NAME:lower() then
            local hum = obj:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                return obj
            end
        end
    end
end
local currentTarget

local function bindDeath(model)
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum then return end

    hum.Died:Connect(function()
        if currentTarget == model then
            currentTarget = nil
        end
    end)
end

local function getRoot(model)
    return model and (model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart"))
end

local function getHRP()
    local char = game.Players.LocalPlayer.Character or game.Players.LocalPlayer.CharacterAdded:Wait()
    return char:WaitForChild("HumanoidRootPart")
end

local function positionBehind(model)
    local hrp = getHRP()
    local root = getRoot(model)
    if not root then return end

    local behindPos = root.Position - (root.CFrame.LookVector * 4)
    hrp.CFrame = CFrame.new(behindPos, root.Position)
end
while running do
    if not currentTarget then
        currentTarget = findTarget()

        if currentTarget then
            bindDeath(currentTarget)
        end
    end

    if currentTarget then
        local hum = currentTarget:FindFirstChildOfClass("Humanoid")

        if not hum or hum.Health <= 0 then
            currentTarget = nil
        else
            positionBehind(currentTarget)
        end
    end

    task.wait(0.05)
end
ThunderTab:CreateToggle({
    Name = "Auto Behind Roku",
    CurrentValue = false,
    Callback = function(state)
        running = state

        if running then
            task.spawn(loop)
        end
    end,
})
-- ============ REROLL TAB ============

local RerollTab = Window:CreateTab("Reroll", 4483362458)

RerollTab:CreateSection("Status")

local statusLabel = RerollTab:CreateLabel("Status: Idle")
local countLabel  = RerollTab:CreateLabel("Rerolls: 0 / 50")
local foundLabel  = RerollTab:CreateLabel("Last accepted: None")

RerollTab:CreateSection("Settings")

local maxRollsInput = RerollTab:CreateInput({
    Name = "Max Rerolls",
    PlaceholderText = "50",
    RemoveTextAfterFocusLost = false,
    Callback = function(val)
        local n = tonumber(val)
        if n and n >= 1 then maxRerolls = math.floor(n) end
    end,
})

local delayInput = RerollTab:CreateInput({
    Name = "Reroll Delay (seconds)",
    PlaceholderText = "0.6",
    RemoveTextAfterFocusLost = false,
    Callback = function(val)
        local n = tonumber(val)
        if n and n >= 0.1 then rerollDelay = n end
    end,
})

local potentialInput = RerollTab:CreateInput({
    Name = "Min Potential (blank = any)",
    PlaceholderText = "e.g. 25",
    RemoveTextAfterFocusLost = false,
    Callback = function(val) end,
})

RerollTab:CreateSection("Controls")

local function getMinPotential()
    return tonumber(potentialInput.Text) or 0
end

local function hasSelectedAbilities()
    for _,v in pairs(selectedAbilities) do if v then return true end end
    return false
end

local function startAutoReroll()
    if isRunning then return end
    isRunning = true
    rerollCount = 0
    foundAbility = nil
    statusLabel:Set("Status: Running...")
    countLabel:Set("Rerolls: 0 / "..maxRerolls)
    _G.Replacing = false

    if hasSelectedAbilities() then
        local minPot = getMinPotential()
        claimAbility.OnClientInvoke = function(results)
            if type(results) == "table" and #results == 50 then
                for _,ability in pairs(results) do
                    if ability and ability.Ability and ability.Potential then
                        if selectedAbilities[ability.Ability] == true then
                            if ability.Potential >= minPot then
                                foundAbility = ability.Ability.." ("..tostring(ability.Potential)..")"
                                foundLabel:Set("Last accepted: "..foundAbility)
                                isRunning = false
                                print("[AutoReroll] Found: "..foundAbility)
                            end
                        end
                    end
                end
            end
            return {}
        end
    end

    task.spawn(function()
        while isRunning and rerollCount < maxRerolls do
            _G.Replacing = false
            local ok, err = pcall(function()
                rerollFunc:InvokeServer(nil, nil, true)
            end)
            if ok then
                rerollCount = rerollCount + 1
                countLabel:Set("Rerolls: "..rerollCount.." / "..maxRerolls)
            else
                statusLabel:Set("Status: Error!")
                warn("[AutoReroll] "..tostring(err))
                task.wait(1)
            end
            if not isRunning then break end
            task.wait(rerollDelay)
        end

        isRunning = false
        task.delay(0.3, function() claimAbility.OnClientInvoke = nil end)

        if foundAbility then
            statusLabel:Set("Status: Found: "..foundAbility.."!")
        elseif rerollCount >= maxRerolls then
            statusLabel:Set("Status: Done! ("..rerollCount.." rolls)")
        else
            statusLabel:Set("Status: Idle")
        end
    end)
end

local function stopAutoReroll()
    if not isRunning then return end
    isRunning = false
    statusLabel:Set("Status: Idle")
end

RerollTab:CreateButton({
    Name = "START Auto Reroll",
    Callback = startAutoReroll,
})

RerollTab:CreateButton({
    Name = "STOP Auto Reroll",
    Callback = stopAutoReroll,
})

-- ============ ABILITIES TAB ============

local AbilitiesTab = Window:CreateTab("Abilities (Breaks Reroll)", 4483362458)

AbilitiesTab:CreateSection("Auto-Accept Abilities")
AbilitiesTab:CreateLabel("(DO NOT USE) Toggle abilities to auto-stop when found in a 50x roll")

local selectedCountLbl = AbilitiesTab:CreateLabel("Selected: 0")

local function updateSelectedCount()
    local count = 0
    for _,v in pairs(selectedAbilities) do if v then count = count+1 end end
    selectedCountLbl:Set("Selected: "..count)
end

AbilitiesTab:CreateButton({
    Name = "Clear All Selections",
    Callback = function()
        for k in pairs(selectedAbilities) do selectedAbilities[k] = false end
        updateSelectedCount()
        Rayfield:Notify({
            Title = "Cleared",
            Content = "All ability selections cleared",
            Duration = 2,
        })
    end,
})

AbilitiesTab:CreateSection("Ability List")

for _, abilityName in ipairs(allAbilities) do
    AbilitiesTab:CreateToggle({
        Name = abilityName,
        CurrentValue = false,
        Flag = "ability_"..abilityName,
        Callback = function(val)
            selectedAbilities[abilityName] = val
            updateSelectedCount()
        end,
    })
end

-- ============ UTILITY TAB ============

local UtilityTab = Window:CreateTab("Utility", 4483362458)

UtilityTab:CreateSection("Ability Rolls")

UtilityTab:CreateButton({
    Name = "Roll 1x Ability",
    Callback = function()
        local ok,err = pcall(function() ReplicatedStorage.Reroll:InvokeServer() end)
        Rayfield:Notify({
            Title = ok and "Success" or "Error",
            Content = ok and "Rolled 1x ability!" or tostring(err),
            Duration = 2,
        })
    end,
})

UtilityTab:CreateButton({
    Name = "Roll 50x Abilities",
    Callback = function()
        local ok,err = pcall(function() ReplicatedStorage.Reroll:InvokeServer(nil,nil,true) end)
        Rayfield:Notify({
            Title = ok and "Success" or "Error",
            Content = ok and "Rolled 50x abilities!" or tostring(err),
            Duration = 2,
        })
    end,
})

UtilityTab:CreateSection("Gear Rolls")

UtilityTab:CreateSlider({
    Name = "Roll Amount",
    Range = {1, 100},
    Increment = 1,
    Suffix = " rolls",
    CurrentValue = 10,
    Flag = "GearAmount",
    Callback = function(val) gearAmount = val end,
})

UtilityTab:CreateButton({
    Name = "Roll Fist",
    Callback = function()
        task.spawn(function()
            local ok = true
            for i = 1, gearAmount do
                local s = pcall(function() ReplicatedStorage.RollGear:InvokeServer("Fist") end)
                if not s then ok = false end
                task.wait(0.05)
            end
            Rayfield:Notify({
                Title = ok and "Success" or "Partial",
                Content = "Rolled Fist x"..gearAmount,
                Duration = 2,
            })
        end)
    end,
})

UtilityTab:CreateButton({
    Name = "Roll Style",
    Callback = function()
        task.spawn(function()
            local ok = true
            for i = 1, gearAmount do
                local s = pcall(function() ReplicatedStorage.RollGear:InvokeServer("Relic") end)
                if not s then ok = false end
                task.wait(0.05)
            end
            Rayfield:Notify({
                Title = ok and "Success" or "Partial",
                Content = "Rolled Style x"..gearAmount,
                Duration = 2,
            })
        end)
    end,
})

UtilityTab:CreateSection("Mass Upgrade")

UtilityTab:CreateSlider({
    Name = "Material Level Threshold",
    Range = {1, 15},
    Increment = 1,
    Suffix = " lvl",
    CurrentValue = 5,
    Flag = "MatThreshold",
    Callback = function(val) matThreshold = val end,
})

local function getUserData()
    local ok, data = pcall(function()
        return getupvalue(getconnections(player.PlayerGui.MainClient.Equipped.Relic.enhance.MouseButton1Click)[1].Function, 4)
    end)
    if ok then return data end
    return nil
end

local function massUpgrade(upgradeType)
    local data = getUserData()
    if not data then
        Rayfield:Notify({Title="Error",Content="Could not get player data",Duration=3})
        return
    end
    local items = upgradeType == "Fist" and data.Fists or data.Relics
    local validMaterials = {}
    for id, fields in pairs(items) do
        if fields.Level <= matThreshold then
            table.insert(validMaterials, id)
        end
    end
    local upgraded = 0
    while #validMaterials >= 4 do
        pcall(function()
            ReplicatedStorage.UpgradeItem:InvokeServer(upgradeType, {
                table.remove(validMaterials),
                table.remove(validMaterials),
                table.remove(validMaterials),
                table.remove(validMaterials),
            })
        end)
        upgraded = upgraded + 1
        task.wait(0.1)
    end
    Rayfield:Notify({Title="Done",Content="Upgraded "..upgraded.." "..upgradeType.."s",Duration=3})
end

UtilityTab:CreateButton({
    Name = "Mass Upgrade Fist",
    Callback = function() task.spawn(function() massUpgrade("Fist") end) end,
})

UtilityTab:CreateButton({
    Name = "Mass Upgrade Style",
    Callback = function() task.spawn(function() massUpgrade("Relic") end) end,
})

UtilityTab:CreateSection("Player")

UtilityTab:CreateButton({
    Name = "Reset Character",
    Callback = function()
        pcall(function() player.Character.Humanoid.Health = 0 end)
    end,
})

UtilityTab:CreateButton({
    Name = "Server Hop",
    Callback = function()
        task.spawn(function()
            local ok,err = pcall(function()
                local placeId = game.PlaceId
                local response = game:HttpGet("https://games.roblox.com/v1/games/"..placeId.."/servers/Public?sortOrder=Asc&limit=100")
                local data = game:GetService("HttpService"):JSONDecode(response)
                local servers = {}
                for _,s in ipairs(data.data) do
                    if s.playing < s.maxPlayers and s.id ~= game.JobId then
                        table.insert(servers, s.id)
                    end
                end
                if #servers > 0 then
                    game:GetService("TeleportService"):TeleportToPlaceInstance(placeId, servers[math.random(1,#servers)], player)
                else
                    Rayfield:Notify({Title="Error",Content="No servers found",Duration=3})
                end
            end)
            if not ok then Rayfield:Notify({Title="Error",Content=tostring(err),Duration=3}) end
        end)
    end,
})

-- ============ QUEST TAB ============

local QuestTab = Window:CreateTab("Quest", 4483362458)

QuestTab:CreateSection("Auto Quest")
QuestTab:CreateLabel("Automatically takes and completes quests in a loop")

local questStatusLbl = QuestTab:CreateLabel("Quest Status: Idle")

local questOptions = {
    "Real Amgogus",
    "Gaming Disorder",
    "Kingdom",
    "Rigged Game",
    "Trouble in the backrooms",
    "Something is in the sewers",
    "Cooking some crossovers",
    "Troubles from another timeline",
    "From another world",
    "Ultra Fair",
}

QuestTab:CreateDropdown({
    Name = "Select Quest",
    Options = questOptions,
    CurrentOption = {"Cooking some crossovers"},
    Flag = "SelectedQuest",
    Callback = function(option)
        selectedQuest = type(option) == "table" and option[1] or option
    end,
})

QuestTab:CreateToggle({
    Name = "Auto Quest",
    CurrentValue = false,
    Flag = "AutoQuestToggle",
    Callback = function(val)
        questRunning = val

        if val then
            questStatusLbl:Set("Quest Status: Running...")
            task.spawn(function()
                while questRunning do
                    local ok1 = pcall(function()
                        ReplicatedStorage:WaitForChild("TakeQuest"):FireServer(selectedQuest)
                    end)

                    if ok1 then
                        print("[AutoQuest] Took quest: "..selectedQuest)
                    else
                        questStatusLbl:Set("Quest Status: Error taking quest")
                        task.wait(2)
                    end

                    local timeout = 0
                    local completed = false
                    while questRunning and timeout < 600 do
                        task.wait(0.5)
                        timeout = timeout + 1
                        pcall(function()
                            local questGui = playerGui:FindFirstChild("MainClient")
                            if questGui then
                                local questFrame = questGui:FindFirstChild("Quest")
                                if questFrame and questFrame.Visible then
                                    local folder = questFrame:FindFirstChild("Folder")
                                    if folder then
                                        local objective = folder:FindFirstChild("Objective")
                                        if objective then
                                            local progress = objective:FindFirstChild("progress")
                                            if progress then
                                                local parts = progress.Text:split("/")
                                                if #parts == 2 then
                                                    local current = tonumber(parts[1]:match("%d+"))
                                                    local total = tonumber(parts[2]:match("%d+"))
                                                    if current and total then
                                                        questStatusLbl:Set("Quest: "..selectedQuest.." ("..current.."/"..total..")")
                                                        if current >= total then
                                                            completed = true
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end)
                        if completed then break end
                    end

                    pcall(function()
                        ReplicatedStorage:WaitForChild("TakeQuest"):FireServer("Completed")
                    end)

                    if completed then
                        print("[AutoQuest] Completed: "..selectedQuest)
                        Rayfield:Notify({
                            Title = "Quest Complete!",
                            Content = selectedQuest,
                            Duration = 2,
                        })
                    end

                    task.wait(0.5)
                end

                questStatusLbl:Set("Quest Status: Idle")
            end)
        else
            questStatusLbl:Set("Quest Status: Idle")
            pcall(function()
                ReplicatedStorage:WaitForChild("TakeQuest"):FireServer("Completed")
            end)
        end
    end,
})

-- ============ MONEY MANIPULATION TAB ============

local MoneyTab = Window:CreateTab("Money Mani", 4483362458)

MoneyTab:CreateSection("Money Manipulation Auto")
MoneyTab:CreateLabel("Make sure Money Manipulation is equipped!")
MoneyTab:CreateLabel("Detects cash on the ground and teleports to collect it")

local moneyStatusLbl = MoneyTab:CreateLabel("Status: Idle")

MoneyTab:CreateSlider({
    Name = "Collection Radius",
    Range = {25, 300},
    Increment = 5,
    Suffix = " studs",
    CurrentValue = 100,
    Flag = "MoneyRadius",
    Callback = function(val) collectRadius = val end,
})

MoneyTab:CreateSlider({
    Name = "Teleport Frequency (x0.1s)",
    Range = {1, 10},
    Increment = 1,
    Suffix = "x0.1s",
    CurrentValue = 3,
    Flag = "MoneyMoveSpeed",
    Callback = function(val) moveSpeed = val * 0.1 end,
})

MoneyTab:CreateToggle({
    Name = "Start Money Mani Auto",
    CurrentValue = false,
    Flag = "MoneyManiToggle",
    Callback = function(val)
        moneyRunning = val

        if val then
            moneyStatusLbl:Set("Status: Running...")

            task.spawn(function()

                local function tryCollect(cashPart)
                    local char = player.Character
                    if not char then return end

                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    if not hrp then return end

                    -- Try touch interaction
                    pcall(function()
                        firetouchinterest(hrp, cashPart, 0)
                        firetouchinterest(hrp, cashPart, 1)
                    end)

                    -- Try proximity prompt
                    pcall(function()
                        local prompt =
                            cashPart:FindFirstChildWhichIsA(
                                "ProximityPrompt",
                                true
                            )

                        if prompt then
                            fireproximityprompt(prompt)
                        end
                    end)

                    -- Small teleport fallback
                    pcall(function()
                        local oldCFrame = hrp.CFrame

                        hrp.CFrame =
                            cashPart.CFrame + Vector3.new(0, 3, 0)

                        task.wait(0.1)

                        firetouchinterest(hrp, cashPart, 0)
                        firetouchinterest(hrp, cashPart, 1)

                        task.wait(0.05)

                        hrp.CFrame = oldCFrame
                    end)
                end

                while moneyRunning do
                    local char = player.Character

                    if not char then
                        task.wait(0.5)
                        continue
                    end

                    local hrp =
                        char:FindFirstChild("HumanoidRootPart")

                    if not hrp then
                        task.wait(0.5)
                        continue
                    end

                    -- Press R
                    VirtualInputManager:SendKeyEvent(
                        true,
                        Enum.KeyCode.R,
                        false,
                        game
                    )

                    task.wait(0.05)

                    VirtualInputManager:SendKeyEvent(
                        false,
                        Enum.KeyCode.R,
                        false,
                        game
                    )

                    local cashObjects = {}

                    for _, obj in pairs(workspace:GetDescendants()) do
                        pcall(function()

                            if obj:IsA("BasePart") then
                                local name = obj.Name:lower()

                                if name:find("cash")
                                or name:find("money")
                                or name:find("coin")
                                or name:find("bill")
                                or name:find("dollar")
                                or name:find("drop") then

                                    local dist =
                                        (hrp.Position - obj.Position).Magnitude

                                    if dist <= collectRadius then
                                        table.insert(cashObjects, {
                                            obj = obj,
                                            dist = dist
                                        })
                                    end
                                end
                            end
                        end)
                    end

                    table.sort(cashObjects, function(a, b)
                        return a.dist < b.dist
                    end)

                    moneyStatusLbl:Set(
                        "Status: Found "
                        ..#cashObjects..
                        " cash objects"
                    )

                    for _, data in ipairs(cashObjects) do
                        if not moneyRunning then
                            break
                        end

                        pcall(function()
                            tryCollect(data.obj)
                        end)

                        task.wait(0.05)
                    end

                    if #cashObjects == 0 then
                        moneyStatusLbl:Set(
                            "Status: Searching..."
                        )
                    end

                    task.wait(moveSpeed)
                end

                moneyStatusLbl:Set("Status: Idle")
            end)
        else
            moneyStatusLbl:Set("Status: Idle")
        end
    end,
})

MoneyTab:CreateSection("Manual Controls")

MoneyTab:CreateButton({
    Name = "Press R Once (Manual)",
    Callback = function()
        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.R, false, game)
        task.wait(0.05)
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.R, false, game)
        Rayfield:Notify({Title="Done",Content="Pressed R",Duration=1})
    end,
})

MoneyTab:CreateButton({
    Name = "Print Cash Object Names (Debug)",
    Callback = function()
        local found = 0
        for _, obj in pairs(game.Workspace:GetDescendants()) do
            pcall(function()
                if obj:IsA("BasePart") then
                    local name = obj.Name:lower()
                    if name:find("cash") or name:find("money") or
                       name:find("coin") or name:find("bill") or
                       name:find("dollar") or name:find("drop") then
                        print("[MoneyMani] Found: "..obj.Name.." at "..tostring(obj:GetFullName()))
                        found = found + 1
                    end
                end
            end)
        end
        Rayfield:Notify({
            Title = "Debug",
            Content = "Found "..found.." cash objects. Check console.",
            Duration = 3,
        })
    end,
})

-- ============ MISC TAB ============

local MiscTab = Window:CreateTab("Misc", 4483362458)

MiscTab:CreateSection("About")
MiscTab:CreateLabel("Auto Reroll GUI  |  by hunter")
MiscTab:CreateLabel("Press Insert to toggle the GUI")
MiscTab:CreateLabel("Rayfield UI Library by Sirius")

print("[Super Ultra Unfair | by hunter] Loaded with Rayfield!")

local TeleportTab = Window:CreateTab("Teleport", 4483362458)
TeleportTab:CreateSection("Map Teleports")
TeleportTab:CreateLabel("Click a button to teleport to locations")

local player = game.Players.LocalPlayer

local teleportPoints = {
    ["Boss"] = Vector3.new(-95.98877716064453, 279.11895751953125, 804.9855346679688),
    ["Cosmetic Shop"] = Vector3.new(97.98877716064453, 278.4604797363281, 804.9855346679688),
    ["Spectre Lab"] = Vector3.new(-140.80101013183594, 280.5058898925781, 466.14324951171875),
    ["Crail Quest"] = Vector3.new(-57.78224182128906, 278.5804748535156, 1083.042724609375),
    ["Sewers"] = Vector3.new(360.4736022949219, 278.40167236328125, 1093.4306640625),
    ["John Quest"] = Vector3.new(67.11705780029297, 278.98052978515625, 1502.106689453125),
    ["Thunderclap Quest"] = Vector3.new(-226.4952850341797, 278.26043701171875, 1313.16015625),
    ["Money Mani Farm Area"] = Vector3.new(243.4434356689453, 278.4604797363281, 805.4573974609375),
    ["Otherworld NPC Area"] = Vector3.new(214.04446411132812, 278.4604797363281, 382.0155334472656),
}

local function teleportTo(pos)
    local char = player.Character or player.CharacterAdded:Wait()
    local hrp = char:WaitForChild("HumanoidRootPart")

    hrp.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0)) -- small anti-clip offset
end

for name, pos in pairs(teleportPoints) do
    TeleportTab:CreateButton({
        Name = "Teleport to " .. name,
        Callback = function()
            teleportTo(pos)
        end,
    })
end
