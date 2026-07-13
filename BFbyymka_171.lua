-- Blox Fruits ymka_171 Cheat | Улучшенная версия 2
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
    Name = "Blox Fruits | ymka_171",
    LoadingTitle = "Загрузка...",
})

local Tabs = {
    Farm = Window:CreateTab("Фарм", 4483362458),
    Fruits = Window:CreateTab("Фрукты", 4483362458),
    Player = Window:CreateTab("Игрок", 4483362458),
    Teleport = Window:CreateTab("ТП", 4483362458),
    Misc = Window:CreateTab("Другое", 4483362458),
}

-- ==================== ФАРМ ====================
Tabs.Farm:CreateToggle({
    Name = "Auto Farm Level (Mobs)",
    CurrentValue = false,
    Callback = function(v)
        getgenv().AutoFarmLevel = v
        Rayfield:Notify({Title = "Auto Farm", Content = v and "ВКЛ (иди в локацию)" or "ВЫКЛ", Duration = 4})
    end
})

Tabs.Farm:CreateToggle({
    Name = "Fruit Notifier + Auto TP",
    CurrentValue = false,
    Callback = function(v)
        getgenv().FruitTP = v
        if v then
            spawn(function()
                while getgenv().FruitTP do
                    for _, obj in pairs(workspace:GetDescendants()) do
                        if obj.Name:find("Fruit") or obj.Name == "Fruit" then
                            local root = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                            if root then
                                root.CFrame = obj.CFrame + Vector3.new(0, 8, 0)
                                Rayfield:Notify({Title = "Фрукт!", Content = "ТП выполнен!", Duration = 3})
                            end
                            wait(5)
                            break
                        end
                    end
                    wait(4)
                end
            end)
        end
    end
})

-- ==================== ФРУКТЫ ====================
Tabs.Fruits:CreateButton({
    Name = "Выдать Random Fruit в инвентарь",
    Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Cousin", "Buy")
        Rayfield:Notify({Title = "Фрукт", Content = "Попытка выдачи фрукта", Duration = 4})
    end
})

Tabs.Fruits:CreateButton({
    Name = "+2 000 000 Beli",
    Callback = function()
        pcall(function() game.Players.LocalPlayer.Data.Beli.Value += 2000000 end)
    end
})

Tabs.Fruits:CreateButton({
    Name = "+20 000 Fragment",
    Callback = function()
        pcall(function() game.Players.LocalPlayer.Data.Fragments.Value += 20000 end)
    end
})

-- ==================== ИГРОК ====================
Tabs.Player:CreateToggle({
    Name = "Godmode",
    CurrentValue = false,
    Callback = function(v)
        local hum = game.Players.LocalPlayer.Character:FindFirstChild("Humanoid")
        if hum then
            hum.MaxHealth = v and 9999999 or 100
            hum.Health = v and 9999999 or 100
        end
    end
})

Tabs.Player:CreateToggle({
    Name = "NoClip",
    CurrentValue = false,
    Callback = function(v)
        getgenv().Noclip = v
    end
})

Tabs.Player:CreateToggle({
    Name = "Infinite Jump",
    CurrentValue = false,
    Callback = function(v)
        getgenv().InfJump = v
    end
})

-- ==================== ТП ====================
Tabs.Teleport:CreateButton({
    Name = "ТП в 1-е Море",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1000, 100, 1000)
    end
})

Tabs.Teleport:CreateButton({
    Name = "ТП во 2-е Море",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-3000, 300, 1000)
    end
})

-- ==================== ДРУГОЕ ====================
Tabs.Misc:CreateButton({
    Name = "Загрузить Infinite Yield (Fly + команды)",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
    end
})

Rayfield:Notify({Title = "Меню загружено!", Content = "Попробуй сейчас. Для Fly используй Infinite Yield.", Duration = 6})
