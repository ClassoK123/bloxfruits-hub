--[[ 
    BLOX FRUITS HUB - BASE
    Compatível: Bunni / Xeno
    Idioma: PT-BR
    OBS: Funções são PLACEHOLDERS
--]]

if not game:IsLoaded() then game.Loaded:Wait() end

-- ==============================
-- SERVIÇOS
-- ==============================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- ==============================
-- DETECÇÃO DE SEA
-- ==============================
local Sea = "Desconhecido"
if game.PlaceId == 2753915549 then
    Sea = "Primeiro Mar"
elseif game.PlaceId == 4442272183 then
    Sea = "Segundo Mar"
elseif game.PlaceId == 7449423635 then
    Sea = "Terceiro Mar"
end

-- ==============================
-- CONFIGURAÇÕES
-- ==============================
local Config = {
    AutoFarm = false,
    AutoFruta = false,
    AutoEspada = false,
    Aimbot = false,
    AutoV4 = false
}

-- ==============================
-- UI LIB (GENÉRICA / EXECUTOR SAFE)
-- ==============================
local UILib = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/main/Library.lua"
))()

local Window = UILib:CreateWindow({
    Title = "Blox Fruits Hub",
    Center = true,
    AutoShow = true
})

-- ==============================
-- ABAS
-- ==============================
local TabFarm = Window:AddTab("Farm")
local TabCombate = Window:AddTab("Combate")
local TabFrutas = Window:AddTab("Frutas")
local TabRaça = Window:AddTab("Raça V4")
local TabTeleport = Window:AddTab("Teleport")
local TabConfig = Window:AddTab("Configurações")

-- ==============================
-- FARM
-- ==============================
TabFarm:AddToggle("Auto Farm (Level)", {
    Default = false,
    Callback = function(v)
        Config.AutoFarm = v
    end
})

TabFarm:AddToggle("Auto Espadas", {
    Default = false,
    Callback = function(v)
        Config.AutoEspada = v
    end
})

-- ==============================
-- COMBATE
-- ==============================
TabCombate:AddToggle("Aimbot", {
    Default = false,
    Callback = function(v)
        Config.Aimbot = v
    end
})

TabCombate:AddButton("Ativar Combate Automático", function()
    -- Placeholder
end)

-- ==============================
-- FRUTAS
-- ==============================
TabFrutas:AddToggle("Auto Pegar Frutas", {
    Default = false,
    Callback = function(v)
        Config.AutoFruta = v
    end
})

TabFrutas:AddButton("Teleportar para Fruta Próxima", function()
    -- Placeholder
end)

-- ==============================
-- RAÇA V4
-- ==============================
TabRaça:AddToggle("Auto Raça V4", {
    Default = false,
    Callback = function(v)
        Config.AutoV4 = v
    end
})

TabRaça:AddButton("Iniciar Trial V4", function()
    -- Placeholder
end)

-- ==============================
-- TELEPORT
-- ==============================
TabTeleport:AddLabel("Mar Atual: " .. Sea)

TabTeleport:AddButton("Teleportar para Ilha", function()
    -- Placeholder
end)

-- ==============================
-- CONFIGURAÇÕES
-- ==============================
TabConfig:AddButton("Salvar Configuração", function()
    -- Placeholder savefile
end)

TabConfig:AddButton("Carregar Configuração", function()
    -- Placeholder loadfile
end)

TabConfig:AddButton("Fechar Menu", function()
    UILib:Unload()
end)

-- ==============================
-- LOOPS (PLACEHOLDER)
-- ==============================
task.spawn(function()
    while task.wait(0.3) do
        if Config.AutoFarm then
            -- lógica de farm aqui
        end

        if Config.Aimbot then
            -- lógica de aimbot aqui
        end

        if Config.AutoFruta then
            -- lógica de frutas aqui
        end

        if Config.AutoV4 then
            -- lógica v4 aqui
        end
    end
end)
