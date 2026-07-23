-- [[ +1 КЛАВИАТУРА/СИЛА: АВТОФАРМ 3 МИР + НАСТРОЙКИ ]] --

local ScreenGui = Instance.new("ScreenGui")
local MainPanel = Instance.new("Frame")
local UICorner = Instance.new("UICorner")
local Title = Instance.new("TextLabel")
local ToggleFarmBtn = Instance.new("TextButton")
local ChangeColorBtn = Instance.new("TextButton")
local Instructions = Instance.new("TextLabel")

-- Настройка GUI
ScreenGui.Name = "FarmGui_World3"
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

MainPanel.Name = "MainPanel"
MainPanel.Parent = ScreenGui
MainPanel.BackgroundColor3 = Color3.fromRGB(35, 35, 45) -- Стартовый цвет
MainPanel.Position = UDim2.new(0.1, 0, 0.2, 0)
MainPanel.Size = UDim2.new(0, 220, 0, 280)
MainPanel.Active = true
MainPanel.Draggable = true -- Панель можно двигать мышкой

UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = MainPanel

Title.Name = "Title"
Title.Parent = MainPanel
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 0, 0, 10)
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Font = Enum.Font.GothamBold
Title.Text = "АВТОФАРМ [3 МИР]"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 18

-- Кнопка Включения/Выключения Фарма
ToggleFarmBtn.Name = "ToggleFarmBtn"
ToggleFarmBtn.Parent = MainPanel
ToggleFarmBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
ToggleFarmBtn.Position = UDim2.new(0.05, 0, 0.2, 0)
ToggleFarmBtn.Size = UDim2.new(0.9, 0, 0, 40)
ToggleFarmBtn.Font = Enum.Font.Gotham
ToggleFarmBtn.Text = "Автофарм: ВЫКЛ"
ToggleFarmBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleFarmBtn.TextSize = 14

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 8)
btnCorner.Parent = ToggleFarmBtn

-- Кнопка Смены Цвета Панели
ChangeColorBtn.Name = "ChangeColorBtn"
ChangeColorBtn.Parent = MainPanel
ChangeColorBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
ChangeColorBtn.Position = UDim2.new(0.05, 0, 0.45, 0)
ChangeColorBtn.Size = UDim2.new(0.9, 0, 0, 40)
ChangeColorBtn.Font = Enum.Font.Gotham
ChangeColorBtn.Text = "Изменить цвет темы"
ChangeColorBtn.TextColor3 = Color3.fromRGB(240, 240, 240)
ChangeColorBtn.TextSize = 14

local colorCorner = Instance.new("UICorner")
colorCorner.CornerRadius = UDim.new(0, 8)
colorCorner.Parent = ChangeColorBtn

-- Инструкция / Статус внутри меню
Instructions.Name = "Instructions"
Instructions.Parent = MainPanel
Instructions.BackgroundTransparency = 1
Instructions.Position = UDim2.new(0.05, 0, 0.65, 0)
Instructions.Size = UDim2.new(0.9, 0, 0, 80)
Instructions.Font = Enum.Font.Gotham
Instructions.Text = "1. Зайдите в 3 Мир\n2. Нажмите АВТОФАРМ\nПанель можно перетаскивать!"
Instructions.TextColor3 = Color3.fromRGB(180, 180, 180)
Instructions.TextSize = 11
Instructions.TextWrapped = true

-- ЛОГИКА СКРИПТА --

local _G = _G or {}
_G.AutoFarmWorld3 = false

-- Функция автокликов и телепорта на финиш 3 Мира
local function startFarming()
    local player = game.Players.LocalPlayer
    
    task.spawn(function()
        while _G.AutoFarmWorld3 do
            -- 1. Симуляция кликов/тапов (получение +1 скорости/силы)
            local clickRemote = game:GetService("ReplicatedStorage"):FindFirstChild("ClickRemote") or 
                                game:GetService("ReplicatedStorage"):FindFirstChild("Tap") or
                                game:GetService("ReplicatedStorage"):FindFirstChild("Events"):FindFirstChild("Click")
            
            if clickRemote and clickRemote:IsA("RemoteEvent") then
                clickRemote:FireServer()
            end
            
            -- 2. Телепорт на финишную зону 3 Мира для получения побед (Wins)
            -- Скрипт ищет триггер победы 3 мира на карте
            local character = player.Character
            if character and character:FindFirstChild("HumanoidRootPart") then
                local world3WinZone = workspace:FindFirstChild("World3") or 
                                      workspace:FindFirstChild("Worlds"):FindFirstChild("3") or
                                      workspace:FindFirstChild("WinZones"):FindFirstChild("World3")
                
                -- Если нашли зону мира, летим к финишу. Если нет — прыгаем вперед на 5000 студий к победе
                if world3WinZone and world3WinZone:FindFirstChild("TouchInterest") then
                    character.HumanoidRootPart.CFrame = world3WinZone.CFrame
                else
                    -- Альтернативный метод: резкий перенос вперед по трассе
                    character.HumanoidRootPart.CFrame = character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -200)
                end
            end
            
            task.wait(0.01) -- Максимальная скорость цикла без вылетов
        end
    end)
end

-- Переключатель кнопки Фарма
ToggleFarmBtn.MouseButton1Click:Connect(function()
    _G.AutoFarmWorld3 = not _G.AutoFarmWorld3
    if _G.AutoFarmWorld3 then
        ToggleFarmBtn.Text = "Автофарм: ВКЛ"
        ToggleFarmBtn.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
        startFarming()
    else
        ToggleFarmBtn.Text = "Автофарм: ВЫКЛ"
        ToggleFarmBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    end
end)

-- Таблица случайных красивых неоновых цветов для кастомизации
local panelColors = {
    Color3.fromRGB(35, 35, 45),   -- Темно-серый (стандарт)
    Color3.fromRGB(45, 25, 65),   -- Фиолетовый киберпанк
    Color3.fromRGB(20, 50, 45),   -- Изумрудный
    Color3.fromRGB(70, 30, 30),   -- Бордовый
    Color3.fromRGB(25, 40, 65),   -- Сапфировый синий
    Color3.fromRGB(20, 20, 20)    -- Глубокий черный
}
local colorIndex = 1

-- Смена цвета меню по клику
ChangeColorBtn.MouseButton1Click:Connect(function()
    colorIndex = colorIndex + 1
    if colorIndex > #panelColors then
        colorIndex = 1
    end
    MainPanel.BackgroundColor3 = panelColors[colorIndex]
end)
