-- ==========================================
-- PET SIM 99 | ТЕЛЕФОННАЯ ВЕРСИЯ
-- ДЛЯ ARCEUS X / HYDROGEN
-- ==========================================

local Player = game:GetService("Players").LocalPlayer
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")

-- ===== НАСТРОЙКИ =====
local CONFIG = {
    FarmCoins = true,      
    AutoHatch = true,      
    AutoSell = true,       
    KeepRarity = 4,        -- Не продавать редких (4+)
}

-- ===== ФАРМ =====
spawn(function()
    while CONFIG.FarmCoins do
        wait(0.05)
        for _, obj in pairs(Workspace:GetDescendants()) do
            if obj:IsA("Part") and obj:FindFirstChild("ClickDetector") then
                local name = obj.Name:lower()
                if string.find(name, "coin") or string.find(name, "gem") then
                    obj.ClickDetector:Click()
                end
            end
        end
    end
end)

-- ===== АВТОХЭТЧ =====
spawn(function()
    while CONFIG.AutoHatch do
        wait(0.1)
        local eggs = Workspace:FindFirstChild("Eggs")
        if eggs then
            for _, egg in pairs(eggs:GetChildren()) do
                local btn = egg:FindFirstChild("HatchButton") or egg:FindFirstChild("ClickDetector")
                if btn then 
                    btn:Click() 
                    break
                end
            end
        end
    end
end)

-- ===== ПРОДАЖА =====
spawn(function()
    while CONFIG.AutoSell do
        wait(0.5)
        local inv = Player.PlayerGui:FindFirstChild("Inventory")
        if inv then
            for _, pet in pairs(inv:GetChildren()) do
                if pet:IsA("Frame") then
                    local rarity = pet:FindFirstChild("Rarity")
                    if rarity and rarity.Value < CONFIG.KeepRarity then
                        local sell = pet:FindFirstChild("SellButton")
                        if sell then
                            sell:Click()
                            wait(0.2)
                        end
                    end
                end
            end
        end
    end
end)

print("✅ Бот запущен на телефоне!")
print("💰 Фармим, открываем яйца, продаём лишнее")

while true do wait(1) end
