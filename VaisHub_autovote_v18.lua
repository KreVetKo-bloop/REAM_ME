-- ========================================================
-- ⚙️ НАСТРОЙКИ СКРИПТА
-- ========================================================
local HUB_NAME = "VaisHub"
local HUB_VERSION = "v0.8 Beta"
local IMAGE_URL = "https://i.imgur.com/8Q3z4Y4.png"

-- ========================================================
-- 🌍 ПЕРЕВОДЫ И ЛОГИКА
-- ========================================================
local VoteModesTranslated = {
    ["Normal"] = {["Русский"]="Обычный", ["English"]="Normal", ["Українська"]="Звичайний", ["Español"]="Normal", ["Deutsch"]="Normal", ["Français"]="Normal", ["Türkçe"]="Normal"},
    ["Hard"] = {["Русский"]="Сложный", ["English"]="Hard", ["Українська"]="Складний", ["Español"]="Difícil", ["Deutsch"]="Schwer", ["Français"]="Difficile", ["Türkçe"]="Zor"},
    ["VeryHard"] = {["Русский"]="Очень сложный", ["English"]="Very Hard", ["Українська"]="Дуже складний", ["Español"]="Muy Difícil", ["Deutsch"]="Sehr Schwer", ["Français"]="Très Difficile", ["Türkçe"]="Çok Zor"},
    ["Insane"] = {["Русский"]="Безумный", ["English"]="Insane", ["Українська"]="Божевільний", ["Español"]="Demencial", ["Deutsch"]="Verrückt", ["Français"]="Insensé", ["Türkçe"]="Deli"},
    ["Nightmare"] = {["Русский"]="Кошмар", ["English"]="Nightmare", ["Українська"]="Кошмар", ["Español"]="Pesadilla", ["Deutsch"]="Alptraum", ["Français"]="Cauchemar", ["Türkçe"]="Kabus"},
    ["BossRush"] = {["Русский"]="Босс Раш", ["English"]="Boss Rush", ["Українська"]="Бос Раш", ["Español"]="Boss Rush", ["Deutsch"]="Boss-Ansturm", ["Français"]="Boss Rush", ["Türkçe"]="Boss Akını"},
    ["ThunderStorm"] = {["Русский"]="Гроза", ["English"]="Thunderstorm", ["Українська"]="Гроза", ["Español"]="Tormenta", ["Deutsch"]="Gewitter", ["Français"]="Orage", ["Türkçe"]="Fırtına"},
    ["Zombie"] = {["Русский"]="Зомби", ["English"]="Zombie", ["Українська"]="Зомбі", ["Español"]="Zombi", ["Deutsch"]="Zombie", ["Français"]="Zombie", ["Türkçe"]="Zombie"},
    ["ZombieV2"] = {["Русский"]="Зомби V2", ["English"]="Zombie V2", ["Українська"]="Зомбі V2", ["Español"]="Zombi V2", ["Deutsch"]="Zombie V2", ["Français"]="Zombie V2", ["Türkçe"]="Zombie V2"},
    ["Christmas"] = {["Русский"]="Рождество", ["English"]="Christmas", ["Українська"]="Різдво", ["Español"]="Navidad", ["Deutsch"]="Weihnachten", ["Français"]="Noël", ["Türkçe"]="Noel"},
    ["Hell"] = {["Русский"]="Ад", ["English"]="Hell", ["Українська"]="Пекло", ["Español"]="Infierno", ["Deutsch"]="Hölle", ["Français"]="Enfer", ["Türkçe"]="Cehennem"},
    ["DarkDimension"] = {["Русский"]="Темное Измерение", ["English"]="Dark Dimension", ["Українська"]="Темний Вимір", ["Español"]="Dimensión Oscura", ["Deutsch"]="Dunkle Dimension", ["Français"]="Dimension Sombre", ["Türkçe"]="Karanlık Boyut"},
    ["Astro"] = {["Русский"]="Астро", ["English"]="Astro", ["Українська"]="Астро", ["Español"]="Astro", ["Deutsch"]="Astro", ["Français"]="Astro", ["Türkçe"]="Astro"},
    ["AstroV2"] = {["Русский"]="Астро V2", ["English"]="Astro V2", ["Українська"]="Астро V2", ["Español"]="Astro V2", ["Deutsch"]="Astro V2", ["Français"]="Astro V2", ["Türkçe"]="Astro V2"},
    ["Soundwave"] = {["Русский"]="СаундВейв", ["English"]="Soundwave", ["Українська"]="СаундВейв", ["Español"]="Soundwave", ["Deutsch"]="Soundwave", ["Français"]="Soundwave", ["Türkçe"]="Soundwave"},
    ["InvasionHoldout"] = {["Русский"]="Оборона вторжения", ["English"]="Invasion Holdout", ["Українська"]="Оборона вторгнення", ["Español"]="Invasion Holdout", ["Deutsch"]="Invasion Holdout", ["Français"]="Invasion Holdout", ["Türkçe"]="Invasion Holdout"},
    ["ZombieAct2"] = {["Русский"]="Зомби Акт 2", ["English"]="Zombie Act 2", ["Українська"]="Зомбі Акт 2", ["Español"]="Zombie Act 2", ["Deutsch"]="Zombie Act 2", ["Français"]="Zombie Act 2", ["Türkçe"]="Zombie Act 2"},
    ["BattleArmorAct1"] = {["Русский"]="Боевая броня Акт 1", ["English"]="Battle Armor Act 1", ["Українська"]="Бойова броня Акт 1", ["Español"]="Battle Armor Act 1", ["Deutsch"]="Battle Armor Act 1", ["Français"]="Battle Armor Act 1", ["Türkçe"]="Battle Armor Act 1"},
    ["Halloween"] = {["Русский"]="Хэллоуин", ["English"]="Halloween", ["Українська"]="Геловін", ["Español"]="Halloween", ["Deutsch"]="Halloween", ["Français"]="Halloween", ["Türkçe"]="Cadılar Bayramı"},
    ["Average"] = {["Русский"]="Средний", ["English"]="Average", ["Українська"]="Середній", ["Español"]="Promedio", ["Deutsch"]="Durchschnittlich", ["Français"]="Moyen", ["Türkçe"]="Ortalama"},
    ["Extreme"] = {["Русский"]="Экстрим", ["English"]="Extreme", ["Українська"]="Екстрим", ["Español"]="Extremo", ["Deutsch"]="Extrem", ["Français"]="Extrême", ["Türkçe"]="Aşırı"}
}

local Langs = {
    ["Русский"] = { 
        FarmT = "⚔️ Фарм", VisT = "👁️ Визуалы", SettT = "⚙️ Настройки", VoteT = "🗳️ Голосование", ItemsT = "📦 Предметы", TitansT = "🚁 Титаны", 
        AFarm = "АВТО ФАРМ", AAtk = "АВТО АТАКА", ESP = "ВКЛЮЧИТЬ ESP", Bind = "КЛАВИША", Lang = "ЯЗЫК", 
        AFK = "АНТИ-АФК", AReady = "АВТО ГОТОВНОСТЬ", AVote = "АВТО ГОЛОСОВАНИЕ", KeySelector = "ВЫБОР КНОПОК ▼", AutoKeyTrigger = "АВТО КНОПКА",
        SpeedText = "СКОРОСТЬ", ThemeText = "ТЕМА МЕНЮ", AlphaText = "ПРОЗРАЧНОСТЬ",
        KeyPrefix = "  Клавиша: [",
        infoText = "⚡ " .. HUB_NAME .. " (" .. HUB_VERSION .. ")\n\n• Состояние: Работает 🟢\n• Было уменьшено кд фарма обновлен язык и добавлена клавиша C\n\nСпасибо за использование!"
    },
    ["English"] = { 
        FarmT = "⚔️ Farm", VisT = "👁️ Visuals", SettT = "⚙️ Settings", VoteT = "🗳️ Voting", ItemsT = "📦 Items", TitansT = "🚁 Titans", 
        AFarm = "AUTO FARM", AAtk = "AUTO ATTACK", ESP = "ENABLE ESP", Bind = "KEYBIND", Lang = "LANGUAGE", 
        AFK = "ANTI-AFK", AReady = "AUTO READY", AVote = "AUTO VOTE", KeySelector = "KEY SELECTOR ▼", AutoKeyTrigger = "AUTO KEY",
        SpeedText = "SPEED", ThemeText = "THEME", AlphaText = "TRANSPARENCY",
        KeyPrefix = "  Key: [",
        infoText = "⚡ " .. HUB_NAME .. " (" .. HUB_VERSION .. ")\n\n• Status: Working 🟢\n• Farm cooldown reduced, language updated, and C key added\n\nThank you for using!"
    },
    ["Українська"] = { 
        FarmT = "⚔️ Фарм", VisT = "👁️ Візуали", SettT = "⚙️ Налаштування", VoteT = "🗳️ Голосування", ItemsT = "📦 Предмети", TitansT = "🚁 Титани", 
        AFarm = "АВТО ФАРМ", AAtk = "АВТО АТАКА", ESP = "УВІМКНУТИ ESP", Bind = "КЛВІША", Lang = "МОВА", 
        AFK = "АНТИ-AFK", AReady = "АВТО ГОТОВНІСТЬ", AVote = "АВТО ГОЛОСУВАННЯ", KeySelector = "ВИБІР КНОПОК ▼", AutoKeyTrigger = "АВТО КНОПКА",
        SpeedText = "ШВИДКІСТЬ", ThemeText = "ТЕМА", AlphaText = "ПРОЗОРИСТЬ",
        KeyPrefix = "  Клавіша: [",
        infoText = "⚡ " .. HUB_NAME .. " (" .. HUB_VERSION .. ")\n\n• Статус: Працює 🟢\n• Зменшено кд фарму, оновлено мову та додано клавішу C\n\nДякуємо за використання!"
    },
    ["Español"] = { 
        FarmT = "⚔️ Farm", VisT = "👁️ Visuales", SettT = "⚙️ Ajustes", VoteT = "🗳️ Votación", ItemsT = "📦 Objetos", TitansT = "🚁 Titanes", 
        AFarm = "AUTO FARM", AAtk = "AUTO ATAQUE", ESP = "ACTIVAR ESP", Bind = "TECLA", Lang = "IDIOMA", 
        AFK = "ANTI-AFK", AReady = "AUTO LISTO", AVote = "AUTO VOTACIÓN", KeySelector = "SELECTOR DE TECLAS ▼", AutoKeyTrigger = "AUTO TECLA",
        SpeedText = "VELOCIDAD", ThemeText = "TEMA", AlphaText = "TRANSPARENCIA",
        KeyPrefix = "  Tecla: [",
        infoText = "⚡ " .. HUB_NAME .. " (" .. HUB_VERSION .. ")\n\n• Estado: Funcionando 🟢\n• Enfriamiento de granja reducido, idioma actualizado y tecla C agregada\n\n¡Gracias por usarlo!"
    },
    ["Deutsch"] = { 
        FarmT = "⚔️ Farmen", VisT = "👁️ Visuelle", SettT = "⚙️ Einstellungen", VoteT = "🗳️ Abstimmung", ItemsT = "📦 Gegenstände", TitansT = "🚁 Titanen", 
        AFarm = "AUTO FARM", AAtk = "AUTO ANGRIFF", ESP = "ESP AKTIVIEREN", Bind = "TASTE", Lang = "SPRACHE", 
        AFK = "ANTI-AFK", AReady = "AUTO BEREIT", AVote = "AUTO ABSTIMMUNG", KeySelector = "TASTEN-AUSWAHL ▼", AutoKeyTrigger = "AUTO TASTE",
        SpeedText = "GESCHWINDIGKEIT", ThemeText = "THEMA", AlphaText = "TRANSPARENZ",
        KeyPrefix = "  Taste: [",
        infoText = "⚡ " .. HUB_NAME .. " (" .. HUB_VERSION .. ")\n\n• Status: Läuft 🟢\n• Farm-Abklingzeit reduziert, Sprache aktualisiert und C-Taste hinzugefügt\n\nDanke fürs Nutzen!"
    },
    ["Français"] = { 
        FarmT = "⚔️ Ferme", VisT = "👁️ Visuels", SettT = "⚙️ Réglages", VoteT = "🗳️ Vote", ItemsT = "📦 Objets", TitansT = "🚁 Titans", 
        AFarm = "AUTO FARM", AAtk = "AUTO ATTAQUE", ESP = "ACTIVER ESP", Bind = "TOUCHE", Lang = "LANGUE", 
        AFK = "ANTI-AFK", AReady = "AUTO PRÊT", AVote = "AUTO VOTE", KeySelector = "SÉLECTEUR DE TOUCHES ▼", AutoKeyTrigger = "AUTO TOUCHE",
        SpeedText = "VITESS", ThemeText = "THÈME", AlphaText = "TRANSPARENCE",
        KeyPrefix = "  Touche: [",
        infoText = "⚡ " .. HUB_NAME .. " (" .. HUB_VERSION .. ")\n\n• Statut: Actif 🟢\n• Recharge de ferme réduite, langue mise à jour et touche C ajoutée\n\nMerci !"
    },
    ["Türkçe"] = { 
        FarmT = "⚔️ Farm", VisT = "👁️ Görseller", SettT = "⚙️ Ayarlar", VoteT = "🗳️ Oylama", ItemsT = "📦 Eşyalar", TitansT = "🚁 Titanlar", 
        AFarm = "OTO FARM", AAtk = "OTO SALDIRI", ESP = "ESP AÇ", Bind = "TUŞ ATAMASI", Lang = "DİL", 
        AFK = "ANTI-AFK", AReady = "OTO HAZIR", AVote = "OTO OYLAMA", KeySelector = "TUŞ SEÇİCİ ▼", AutoKeyTrigger = "OTO TUŞ",
        SpeedText = "HIZ", ThemeText = "TEMA", AlphaText = "SAYDAMLIK",
        KeyPrefix = "  Tuş: [",
        infoText = "⚡ " .. HUB_NAME .. " (" .. HUB_VERSION .. ")\n\n• Durum: Çalışıyor 🟢\n• Farm bekleme süresi azaltıldı, dil güncellendi ve C tuşu eklendi\n\nKullandığınız için teşekkürler!"
    }
}

-- Сервисы Roblox
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local VIM = game:GetService("VirtualInputManager")
local VU = game:GetService("VirtualUser")
local RS = game:GetService("ReplicatedStorage")
local CoolPlr = game.Players.LocalPlayer

-- Состояние логики
local Turn, AttackTurn, EspTurn, AfkTurn, AutoReadyTurn, AutoVoteTurn, AutoKeyTurn = false, false, false, false, false, false, false
local AutoUnequipTurn = false
local AutoPickupTurn, PickupHoldMode = false, false

-- ===== ПРИОРИТЕТ ПРЕДМЕТОВ: летим к выбранным предметам раньше, чем бить врагов =====
-- Список предметов собран с вики ST: Blockade Battlefront (Flashdrives, Inventory, Astro Technology Research).
local ItemPriority = {
    on = false,     -- главный переключатель
    busy = false,   -- true, пока летим к предмету (фарм в это время ждёт)
    speed = 140,    -- скорость полёта, стадов в секунду
    maxDist = 500,  -- предметы дальше этого расстояния игнорируются
    skillInterval = 10,   -- при подборе умения жмутся не чаще, чем раз в N секунд (0 = совсем не жать)
    lastPickupSkill = 0,
    paused = false, -- true: мы вне матча (наблюдение / лобби), предметы не трогаем
    pausedWhy = "",
    setStatus = function() end,
    enabled = {},   -- какие предметы включены
    db = {
        { id = "clockspider", ru = "Часовой паук (Clock Spider)", en = "Clock Spider", keys = { "clockspider" } },
        { id = "x18core", ru = "X18 Core", en = "X18 Core", keys = { "x18core" } },
        { id = "energycore", ru = "Energy Core Base", en = "Energy Core Base", keys = { "energycorebase" } },
        { id = "fd1", ru = "Флешка #1", en = "Flashdrive #1", keys = { "flashdrive1" } },
        { id = "fd2", ru = "Флешка #2", en = "Flashdrive #2", keys = { "flashdrive2" } },
        { id = "fd3", ru = "Флешка #3", en = "Flashdrive #3", keys = { "flashdrive3" } },
        { id = "fd4", ru = "Флешка #4", en = "Flashdrive #4", keys = { "flashdrive4" } },
        { id = "fd5", ru = "Флешка #5", en = "Flashdrive #5", keys = { "flashdrive5" } },
        { id = "fd6", ru = "Флешка #6", en = "Flashdrive #6", keys = { "flashdrive6" } },
        { id = "fdA", ru = "Флешка #A", en = "Flashdrive #A", keys = { "flashdrivea", "drivea" } },
        { id = "fdB", ru = "Флешка #B", en = "Flashdrive #B", keys = { "flashdriveb", "driveb" } },
        { id = "fdC", ru = "Флешка #C", en = "Flashdrive #C", keys = { "flashdrivec", "drivec" } },
        { id = "fdD", ru = "Флешка #D", en = "Flashdrive #D", keys = { "flashdrived", "drived" } },
        { id = "fdE", ru = "Флешка #E", en = "Flashdrive #E", keys = { "flashdrivee", "drivee" } },
        { id = "fdSdFE0", ru = "Флешка #SdFE0", en = "Flashdrive #SdFE0", keys = { "sdfe0" } },
        { id = "token", ru = "Токен туалета", en = "Toilet Token", keys = { "toilettoken" } },
        { id = "astrotoken", ru = "Астро токен", en = "Astro Token", keys = { "astrotoken" } },
        { id = "greencore", ru = "Green Core Energy", en = "Green Core Energy", keys = { "greencoreenergy", "greencorebase" } },
        { id = "transmitter", ru = "Странный передатчик", en = "Weird Transmitter", keys = { "weirdtransmitter" } },
        { id = "lightning", ru = "Модуль молнии", en = "Lightning Module", keys = { "lightningmodule" } },
        { id = "ember", ru = "Пылающий уголь", en = "Scorching Ember", keys = { "scorchingember" } },
        { id = "keycard", ru = "Ключ-карта", en = "Keycard", keys = { "keycard" } },
        { id = "s_trooperblaster", ru = "Образец: Trooper Blaster", en = "Sample: Trooper Blaster", keys = { "trooperblaster" } },
        { id = "s_trooperspinner", ru = "Образец: Trooper Spinner", en = "Sample: Trooper Spinner", keys = { "trooperspinner" } },
        { id = "s_specialistblaster", ru = "Образец: Specialist Blaster", en = "Sample: Specialist Blaster", keys = { "specialistblaster" } },
        { id = "s_specialistspinner", ru = "Образец: Specialist Spinner", en = "Sample: Specialist Spinner", keys = { "specialistspinner" } },
        { id = "s_striderleg", ru = "Образец: Strider Leg", en = "Sample: Strider Leg", keys = { "striderleg" } },
        { id = "s_interceptorwing", ru = "Образец: Interceptor Wing", en = "Sample: Interceptor Wing", keys = { "interceptorwing" } },
        { id = "s_interceptorgoggles", ru = "Образец: Interceptor Goggles", en = "Sample: Interceptor Goggles", keys = { "interceptorgoggles" } },
        { id = "s_interceptorspinner", ru = "Образец: Interceptor Spinner", en = "Sample: Interceptor Spinner", keys = { "interceptorspinner" } },
        { id = "s_impactorcannon", ru = "Образец: Impactor Cannon", en = "Sample: Impactor Cannon", keys = { "impactorcannon" } },
        { id = "s_impactorlaser", ru = "Образец: Impactor Laser", en = "Sample: Impactor Laser", keys = { "impactorlaser" } },
        { id = "s_highimpactorcannon", ru = "Образец: High Impactor Cannon", en = "Sample: High Impactor Cannon", keys = { "highimpactorcannon" } },
        { id = "s_highimpactorlaser", ru = "Образец: High Impactor Laser", en = "Sample: High Impactor Laser", keys = { "highimpactorlaser" } },
        { id = "s_destructorlaser", ru = "Образец: Destructor Laser", en = "Sample: Destructor Laser", keys = { "destructorlaser" } },
        { id = "s_destructorblaster", ru = "Образец: Destructor Blaster", en = "Sample: Destructor Blaster", keys = { "destructorblaster" } },
        { id = "s_destructorcore", ru = "Образец: Destructor Core", en = "Sample: Destructor Core", keys = { "destructorcore" } },
        { id = "s_obliteratorblaster", ru = "Образец: Obliterator Blaster", en = "Sample: Obliterator Blaster", keys = { "obliteratorblaster" } },
        { id = "s_obliteratorspinner", ru = "Образец: Obliterator Spinner", en = "Sample: Obliterator Spinner", keys = { "obliteratorspinner" } },
    },
}
for _, it in ipairs(ItemPriority.db) do ItemPriority.enabled[it.id] = true end

-- ===== ТИТАН-ФАРМ: копим очки, ждём вертолёт, покупаем Titan Request и используем =====
-- Цены по вики ST: Blockade Battlefront (Helicopter shop): Titan Request 2200, Special Titan Request 7000.
local TitanFarm = {
    on = false,
    special = false,        -- false: обычный Titan Request, true: Special
    price = 2200,
    specialPrice = 7000,
    reserve = 0,            -- сколько оставлять в запасе
    busy = false,           -- летим к вертолёту / покупаем
    using = false,          -- используем запрос (инвентарь не убирает предмет из рук)
    learnedBuy = {},        -- запомненные запросы покупки: normal / special
    status = "",
    moneySource = nil,
}
TitanFarm.setStatus = function(txt) TitanFarm.status = txt end
ItemPriority.keyBusyName = nil
ItemPriority.keyBusyUntil = 0

-- ===== СТАТИСТИКА (вкладка "Инфо") =====
local Stats = {
    session = nil,
    total = nil,
    killsFromGame = false,   -- true, если счётчик убийств нашёлся в самой игре (leaderstats)
    add = function() end,
    recordLoot = function() end,
    recordSpawn = function() end,
    render = function() end,
}

-- авто готовность: сколько секунд ждать после конца матча и на каком расстоянии зона ещё считается нужной
local ReadyCfg = { delay = 20, maxDist = 1000 }
local OpenKey = Enum.KeyCode.LeftAlt
local CurrentLang = "Русский"
local SelectedVoteMode = nil
local SelectedSpeed = 16

-- Переменные автофарма (КД 0.2 секунды)
local FarmDelay = 0.2 
local EnemyDetectedTime = 0
local WaitingForFarm = false
local AttackDebounce = false

local SelectedKeys = {
    X = false, T = false, F = false, H = false, Y = false, 
    G = false, v = false, B = false, Z = false, R = false, 
    E = false, Q = false, U = false, C = false
}

local keyButtonsMap = {}

if CoolPlr.PlayerGui:FindFirstChild("BlockadeHub_Final") then
    CoolPlr.PlayerGui.BlockadeHub_Final:Destroy()
end

local Gui = Instance.new("ScreenGui", CoolPlr.PlayerGui)
Gui.Name = "BlockadeHub_Final"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.DisplayOrder = 999999

local function getAsset(url)
    local success, result = pcall(function()
        local filename = "blockade_splash.png"
        if isfile and isfile(filename) then
            return getcustomasset(filename)
        elseif writefile and getcustomasset then
            local data = game:HttpGet(url)
            if data then
                writefile(filename, data)
                return getcustomasset(filename)
            end
        end
        return "rbxassetid://13861514339"
    end)
    if success and result then return result end
    return "rbxassetid://13861514339"
end

local function makeDraggable(frame, parentFrame)
    local dragging = false
    local dragInput, dragStart, startPos

    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = parentFrame.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            local viewport = workspace.CurrentCamera.ViewportSize
            
            local newX = startPos.X.Offset + delta.X
            local newY = startPos.Y.Offset + delta.Y
            
            local maxX = viewport.X - parentFrame.AbsoluteSize.X
            local maxY = viewport.Y - parentFrame.AbsoluteSize.Y
            
            newX = math.clamp(newX, 0, maxX)
            newY = math.clamp(newY, 0, maxY)

            parentFrame.Position = UDim2.new(0, newX, 0, newY)
        end
    end)
end

for _, v in pairs(getconnections(CoolPlr.Idled)) do v:Disable() end

task.spawn(function()
    while task.wait(25) do
        if AfkTurn then
            pcall(function()
                local hrp = CoolPlr.Character and CoolPlr.Character:FindFirstChild("HumanoidRootPart")
                local cam = workspace.CurrentCamera
                VU:CaptureController()
                VU:MouseMoveEvent(Vector2.new(200, 200), cam.CFrame)
                if hrp then
                    local oldCF = hrp.CFrame
                    hrp.CFrame = oldCF * CFrame.new(0.1, 0, 0.1)
                    task.wait(0.1)
                    hrp.CFrame = oldCF
                end
                VU:Button1Down(Vector2.new(0,0), cam.CFrame); task.wait(0.1); VU:Button1Up(Vector2.new(0,0), cam.CFrame)
            end)
        end
    end
end)

-- ========================================================
-- 🗳️ АВТО ГОЛОСОВАНИЕ (v3, под экран "CHOOSE THE MISSION")
-- Как работает:
--   1) находит на экране карточку выбранной миссии по её названию
--      (SOUNDWAVE, HALLOWEEN, ZOMBIE ACT 2 и т.д.);
--   2) голосует: сначала вызывает обработчики кнопки, если не вышло —
--      делает реальный виртуальный клик мышью по карточке;
--   3) проверяет счётчик "(x0)" на карточке: если вырос — голос засчитан;
--   4) всё пишет в консоль (F9) со строками [VaisHub AutoVote].
-- ========================================================
local VOTE_DEBUG = true
local GuiService = game:GetService("GuiService")
local lastVoteLog = ""
local function voteLog(msg)
    if VOTE_DEBUG and msg ~= lastVoteLog then
        lastVoteLog = msg
        print("[" .. HUB_NAME .. " AutoVote] " .. msg)
    end
end

local function normStr(s)
    return (tostring(s):lower():gsub("[%s%p]", ""))
end

-- допустимые названия режима (внутреннее имя + все переводы)
local voteNameSets = {}
local function getModeNames(mode)
    if not voteNameSets[mode] then
        local set = { [normStr(mode)] = true }
        if VoteModesTranslated[mode] then
            for _, name in pairs(VoteModesTranslated[mode]) do
                set[normStr(name)] = true
            end
        end
        voteNameSets[mode] = set
    end
    return voteNameSets[mode]
end

local function isReallyVisible(obj)
    local cur = obj
    while cur and cur ~= game do
        if cur:IsA("GuiObject") and not cur.Visible then return false end
        if cur:IsA("ScreenGui") and not cur.Enabled then return false end
        cur = cur.Parent
    end
    return obj.AbsoluteSize.X > 0 and obj.AbsoluteSize.Y > 0
end

-- ищем подпись карточки с названием режима
local cachedLabel, cachedLabelMode = nil, nil
local function findModeLabel(mode)
    local pg = CoolPlr:FindFirstChild("PlayerGui")
    if not pg then return nil end

    if cachedLabel and cachedLabelMode == mode and cachedLabel:IsDescendantOf(pg) and isReallyVisible(cachedLabel) then
        return cachedLabel
    end

    local names = getModeNames(mode)
    for _, d in ipairs(pg:GetDescendants()) do
        if not d:IsDescendantOf(Gui) then
            local hit = false
            if d:IsA("TextLabel") or d:IsA("TextButton") then
                hit = names[normStr(d.Text)] == true
            end
            if not hit and d:IsA("GuiButton") then
                hit = names[normStr(d.Name)] == true
            end
            if hit and isReallyVisible(d) then
                cachedLabel, cachedLabelMode = d, mode
                return d
            end
        end
    end
    return nil
end

-- счётчик голосов вида "(x0)" внутри карточки
local function readCount(card)
    for _, d in ipairs(card:GetDescendants()) do
        if d:IsA("TextLabel") then
            local n = d.Text:match("^%s*%(?[xX]%s*(%d+)%)?%s*$")
            if n then return tonumber(n) end
        end
    end
    return nil
end

-- карточка = ближайший родитель подписи, внутри которого есть счётчик
local function findCard(label)
    local cur = label
    for _ = 1, 6 do
        local par = cur.Parent
        if not par or not par:IsA("GuiObject") then break end
        cur = par
        if readCount(cur) ~= nil then return cur end
    end
    return label.Parent and label.Parent:IsA("GuiObject") and label.Parent or label
end

-- кнопка, по которой можно кликнуть (если у карточки она есть)
local function pickClickable(label, card)
    local cur = label
    while cur and cur ~= card.Parent do
        if cur:IsA("GuiButton") then return cur end
        cur = cur.Parent
    end
    local best, bestArea = nil, 0
    for _, d in ipairs(card:GetDescendants()) do
        if d:IsA("GuiButton") and isReallyVisible(d) then
            local area = d.AbsoluteSize.X * d.AbsoluteSize.Y
            if area > bestArea then best, bestArea = d, area end
        end
    end
    return best
end

-- вызвать обработчики кнопки напрямую
local function fireSignals(btn)
    local fired = false
    if getconnections then
        for _, sigName in ipairs({ "MouseButton1Click", "Activated", "MouseButton1Down", "MouseButton1Up" }) do
            local okC, conns = pcall(function() return getconnections(btn[sigName]) end)
            if okC and conns and #conns > 0 then
                for _, c in ipairs(conns) do
                    pcall(function() c:Fire() end)
                end
                fired = true
                if sigName == "MouseButton1Click" or sigName == "Activated" then break end
            end
        end
    elseif firesignal then
        pcall(function() firesignal(btn.MouseButton1Click) end)
        pcall(function() firesignal(btn.Activated) end)
        fired = true
    end
    return fired
end

-- координаты центра элемента в системе координат окна (как у мыши)
local function viewportPoint(gui)
    local sg = gui:FindFirstAncestorOfClass("ScreenGui")
    local inset = Vector2.new(0, 0)
    if not (sg and sg.IgnoreGuiInset) then inset = GuiService:GetGuiInset() end
    return Vector2.new(
        gui.AbsolutePosition.X + gui.AbsoluteSize.X / 2 + inset.X,
        gui.AbsolutePosition.Y + gui.AbsoluteSize.Y / 2 + inset.Y
    )
end

-- виден ли центр элемента на экране (и не обрезан ли прокруткой)
local function isOnScreen(gui)
    local p = viewportPoint(gui)
    local vp = workspace.CurrentCamera.ViewportSize
    if p.X < 4 or p.Y < 4 or p.X > vp.X - 4 or p.Y > vp.Y - 4 then return false end
    local cp = gui.AbsolutePosition + gui.AbsoluteSize / 2
    local cur = gui.Parent
    while cur and cur:IsA("GuiObject") do
        if cur:IsA("ScrollingFrame") or cur.ClipsDescendants then
            local ap, sz = cur.AbsolutePosition, cur.AbsoluteSize
            if cp.X < ap.X or cp.X > ap.X + sz.X or cp.Y < ap.Y or cp.Y > ap.Y + sz.Y then
                return false
            end
        end
        cur = cur.Parent
    end
    return true
end

-- виртуальный клик через VirtualInputManager
local function vimClick(gui)
    local p = viewportPoint(gui)
    VIM:SendMouseMoveEvent(p.X, p.Y, game)
    task.wait(0.05)
    VIM:SendMouseButtonEvent(p.X, p.Y, 0, true, game, 0)
    task.wait(0.05)
    VIM:SendMouseButtonEvent(p.X, p.Y, 0, false, game, 0)
end

-- настоящий клик: двигаем реальный курсор к элементу и жмём кнопку мыши.
-- Нужны функции экзекутора mousemoverel + mouse1click (или mouse1press/mouse1release).
local function realClick(gui)
    local canPress = mouse1click or (mouse1press and mouse1release)
    if not (mousemoverel and canPress) then
        voteLog("у экзекутора нет mousemoverel/mouse1click, использую виртуальный клик")
        vimClick(gui)
        return false
    end
    local reached = false
    for _ = 1, 14 do
        local target = viewportPoint(gui)
        local cur = UIS:GetMouseLocation()
        local dx, dy = target.X - cur.X, target.Y - cur.Y
        if math.abs(dx) <= 4 and math.abs(dy) <= 4 then reached = true; break end
        mousemoverel(dx, dy)
        task.wait(0.06)
    end
    if not reached then
        voteLog("не удалось точно навести курсор, использую виртуальный клик")
        vimClick(gui)
        return false
    end
    task.wait(0.05)
    if mouse1click then
        mouse1click()
    else
        mouse1press(); task.wait(0.05); mouse1release()
    end
    return true
end

-- кнопка-стрелка листания ("<" / ">") рядом с карточками
local function findArrowButton(direction, card)
    local sg = card:FindFirstAncestorOfClass("ScreenGui")
    if not sg then return nil end
    local symbols = (direction == "right")
        and { [">"] = true, ["›"] = true, ["»"] = true, ["▶"] = true, ["→"] = true, ["►"] = true }
        or { ["<"] = true, ["‹"] = true, ["«"] = true, ["◀"] = true, ["←"] = true, ["◄"] = true }
    local words = (direction == "right") and { "right", "next", "forward" } or { "left", "prev", "back" }

    local best, bestX
    for _, d in ipairs(sg:GetDescendants()) do
        if d:IsA("GuiButton") and isReallyVisible(d) then
            local match = false
            local texts = {}
            if d:IsA("TextButton") then table.insert(texts, d.Text) end
            for _, c in ipairs(d:GetChildren()) do
                if c:IsA("TextLabel") then table.insert(texts, c.Text) end
            end
            for _, t in ipairs(texts) do
                if symbols[(tostring(t):gsub("%s", ""))] then match = true end
            end
            if not match then
                local n = d.Name:lower()
                for _, w in ipairs(words) do
                    if n:find(w) then match = true end
                end
            end
            if match then
                local x = d.AbsolutePosition.X
                if not best or (direction == "right" and x > bestX) or (direction == "left" and x < bestX) then
                    best, bestX = d, x
                end
            end
        end
    end
    return best
end

-- подвести карточку в видимую область (прокрутка / страницы / стрелки)
local function scrollToCard(card)
    if isOnScreen(card) then return true end

    -- 1) обычная прокрутка ScrollingFrame
    local sf = card:FindFirstAncestorOfClass("ScrollingFrame")
    if sf then
        voteLog("карточка вне экрана, докручиваю " .. sf:GetFullName())
        pcall(function()
            local offX = card.AbsolutePosition.X - sf.AbsolutePosition.X + sf.CanvasPosition.X - (sf.AbsoluteSize.X - card.AbsoluteSize.X) / 2
            local offY = card.AbsolutePosition.Y - sf.AbsolutePosition.Y + sf.CanvasPosition.Y - (sf.AbsoluteSize.Y - card.AbsoluteSize.Y) / 2
            sf.CanvasPosition = Vector2.new(math.max(0, offX), math.max(0, offY))
        end)
        task.wait(0.3)
        if isOnScreen(card) then return true end
    end

    -- 2) UIPageLayout
    local par = card.Parent
    while par and par:IsA("GuiObject") do
        local pl = par:FindFirstChildOfClass("UIPageLayout")
        if pl then
            pcall(function() pl:JumpTo(card) end)
            task.wait(0.5)
            if isOnScreen(card) then return true end
            break
        end
        par = par.Parent
    end

    -- 3) стрелки листания
    for i = 1, 25 do
        if isOnScreen(card) then return true end
        local vp = workspace.CurrentCamera.ViewportSize
        local dir = (viewportPoint(card).X > vp.X / 2) and "right" or "left"
        local arrow = findArrowButton(dir, card)
        if not arrow then
            voteLog("стрелка листания '" .. dir .. "' не найдена")
            break
        end
        voteLog("листаю стрелкой '" .. dir .. "': " .. arrow:GetFullName())
        if not (i % 2 == 1 and fireSignals(arrow)) then
            realClick(arrow)
        end
        task.wait(0.4)
    end
    return isOnScreen(card)
end

-- ========================================================
-- 📚 ЗАПОМИНАНИЕ ГОЛОСА: пока скрипт включён, он видит, какой Remote
-- игра вызывает при клике по карточке. Один раз кликни по любой
-- карточке вручную -> дальше скрипт голосует этим Remote за любой режим
-- без мыши и без листания.
-- ========================================================
local nameToMode = {}
for modeKey, names in pairs(VoteModesTranslated) do
    nameToMode[normStr(modeKey)] = modeKey
    for _, n in pairs(names) do nameToMode[normStr(n)] = modeKey end
end

local remoteNoise = { "mouse", "move", "camera", "ping", "heartbeat", "cursor", "look", "step", "tick", "sync", "replicate" }
local learnedExact, learnedTemplate = {}, nil
local spyCalls = 0

local function fmtArg(v)
    local t = typeof(v)
    if t == "string" or t == "number" or t == "boolean" then return t .. ":" .. tostring(v) end
    if t == "Instance" then return "Instance:" .. v:GetFullName() end
    return t
end

local function onRemoteCall(remote, method, args)
    local lname = remote.Name:lower()
    for _, bad in ipairs(remoteNoise) do
        if lname:find(bad, 1, true) then return end
    end
    local parts = {}
    for i = 1, math.min(args.n, 8) do parts[i] = fmtArg(args[i]) end

    for i = 1, args.n do
        local a = args[i]
        if type(a) == "string" then
            local k = normStr(a)
            if k:find("titanrequest", 1, true) then
                local copy = { n = args.n }
                for j = 1, args.n do copy[j] = args[j] end
                local kind = k:find("special", 1, true) and "special" or "normal"
                TitanFarm.learnedBuy[kind] = { remote = remote, method = method, args = copy }
                print("[TitanFarm] 📚 запомнил покупку (" .. kind .. "): " .. remote:GetFullName() .. "(" .. table.concat(parts, ", ") .. ")")
            end
        end
    end

    local matchedMode, matchedIdx
    for i = 1, args.n do
        local a = args[i]
        if type(a) == "string" then
            local md = nameToMode[normStr(a)]
            if md then matchedMode, matchedIdx = md, i; break end
        end
    end

    if matchedMode then
        local copy = { n = args.n }
        for i = 1, args.n do copy[i] = args[i] end
        learnedExact[matchedMode] = { remote = remote, method = method, args = copy }
        learnedTemplate = { remote = remote, method = method, args = copy, idx = matchedIdx }
        print("[" .. HUB_NAME .. " AutoVote] 📚 запомнил голос: " .. remote:GetFullName() .. "(" .. table.concat(parts, ", ") .. ") -> режим " .. matchedMode)
    elseif spyCalls < 40 then
        spyCalls = spyCalls + 1
        print("[" .. HUB_NAME .. " AutoVote] remote: " .. remote:GetFullName() .. "(" .. table.concat(parts, ", ") .. ")")
    end
end

if hookmetamethod and getnamecallmethod then
    local okSpy, errSpy = pcall(function()
        local old
        local function hook(self, ...)
            local method = getnamecallmethod()
            if (method == "FireServer" or method == "InvokeServer") and typeof(self) == "Instance" and not (checkcaller and checkcaller()) then
                local cls = self.ClassName
                if cls == "RemoteEvent" or cls == "RemoteFunction" then
                    task.defer(onRemoteCall, self, method, table.pack(...))
                end
            end
            return old(self, ...)
        end
        old = hookmetamethod(game, "__namecall", newcclosure and newcclosure(hook) or hook)
    end)
    if not okSpy then
        warn("[" .. HUB_NAME .. " AutoVote] не удалось поставить перехват Remote: " .. tostring(errSpy))
    end
else
    print("[" .. HUB_NAME .. " AutoVote] у экзекутора нет hookmetamethod, запоминание голоса недоступно")
end

-- как записан режим в аргументе: повторяем стиль образца (регистр, пробелы)
local function formatLike(sample, mode)
    local base = mode
    local en = (VoteModesTranslated[mode] and VoteModesTranslated[mode]["English"]) or mode
    if sample:find("%s") then base = en end
    if sample == sample:upper() and sample ~= sample:lower() then
        base = base:upper()
    elseif sample == sample:lower() then
        base = base:lower()
    end
    return base
end

local function replayVote(mode)
    local remote, method, args
    local rec = learnedExact[mode]
    if rec then
        remote, method, args = rec.remote, rec.method, rec.args
    elseif learnedTemplate then
        remote, method = learnedTemplate.remote, learnedTemplate.method
        args = { n = learnedTemplate.args.n }
        for i = 1, args.n do args[i] = learnedTemplate.args[i] end
        args[learnedTemplate.idx] = formatLike(tostring(learnedTemplate.args[learnedTemplate.idx]), mode)
    else
        return false
    end
    if not remote or not remote:IsDescendantOf(game) then return false end
    voteLog("повторяю Remote " .. remote:GetFullName() .. " для режима " .. mode)
    if method == "FireServer" then
        remote:FireServer(table.unpack(args, 1, args.n))
    else
        task.spawn(function() pcall(function() remote:InvokeServer(table.unpack(args, 1, args.n)) end) end)
    end
    return true
end

-- диагностика: структура карточки в консоль и в файл VaisHub_dump.txt
local function dumpTree(root, depth, lines, indent)
    if depth > 3 or #lines > 80 then return end
    for _, c in ipairs(root:GetChildren()) do
        local extra = ""
        if c:IsA("TextLabel") or c:IsA("TextButton") then
            extra = ' "' .. tostring(c.Text):sub(1, 30) .. '"'
        end
        lines[#lines + 1] = indent .. c.ClassName .. " " .. c.Name .. extra
        dumpTree(c, depth + 1, lines, indent .. "  ")
    end
end

local function dumpCard(label, card)
    local lines = { "=== ДИАГНОСТИКА карточки ===" }
    local chain, cur = {}, label
    while cur and cur ~= game do
        table.insert(chain, 1, cur.ClassName .. ":" .. cur.Name)
        cur = cur.Parent
    end
    lines[#lines + 1] = "путь: " .. table.concat(chain, " > ")
    lines[#lines + 1] = "карточка: " .. card:GetFullName() .. " | размер " .. math.floor(card.AbsoluteSize.X) .. "x" .. math.floor(card.AbsoluteSize.Y) .. " | позиция " .. math.floor(card.AbsolutePosition.X) .. "," .. math.floor(card.AbsolutePosition.Y)
    local sf = card:FindFirstAncestorOfClass("ScrollingFrame")
    if sf then
        lines[#lines + 1] = "ScrollingFrame: " .. sf:GetFullName() .. " | canvasX " .. math.floor(sf.CanvasPosition.X) .. " из " .. math.floor(sf.AbsoluteCanvasSize.X)
    else
        lines[#lines + 1] = "ScrollingFrame: нет"
    end
    dumpTree(card, 1, lines, "  ")
    local text = table.concat(lines, "\n")
    print(text)
    if writefile then pcall(function() writefile("VaisHub_dump.txt", text) end) end
end

-- действия голосования
local function doAction(kind, mode, label, card)
    if kind == "remote" then
        return replayVote(mode)
    elseif kind == "signals" then
        local target = pickClickable(label, card)
        if target and fireSignals(target) then
            voteLog("вызвал кнопку " .. target:GetFullName())
            return true
        end
        return false
    end
    -- клик мышью: карточка обязательно должна быть на экране, иначе попадём в чужую
    if not scrollToCard(card) then
        voteLog("карточка вне экрана и прокрутить не удалось: клик мышью пропускаю, чтобы не нажать чужую")
        return false
    end
    if kind == "mouse" then
        voteLog("клик мышью по карточке (курсор сам переместится)")
        realClick(card)
    else
        voteLog("виртуальный клик по карточке")
        vimClick(card)
    end
    return true
end

local function buildPlan(mode)
    local plan = {}
    if learnedExact[mode] or learnedTemplate then table.insert(plan, "remote") end
    table.insert(plan, "signals")
    table.insert(plan, "mouse")
    table.insert(plan, "vim")
    return plan
end

-- запасной путь: RemoteEvent с "vote" в названии
local cachedVoteRemote = nil
local function findVoteRemote()
    if cachedVoteRemote and cachedVoteRemote:IsDescendantOf(game) then
        return cachedVoteRemote
    end
    cachedVoteRemote = nil
    local fallback
    for _, v in ipairs(RS:GetDescendants()) do
        if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then
            local n = v.Name:lower()
            if n == "vote" then cachedVoteRemote = v; return v end
            if not fallback and n:find("vote") then fallback = v end
        end
    end
    cachedVoteRemote = fallback
    return fallback
end

local dumpsDone = 0
task.spawn(function()
    local function freshState(mode)
        return { mode = mode, label = nil, card = nil, plan = nil, step = 0, done = false, baseline = nil, lastAct = 0, lastSeen = 0 }
    end
    local state = freshState(nil)
    local lastRemote = 0
    while true do
        task.wait(0.5)
        if AutoVoteTurn and SelectedVoteMode ~= nil then
            local ok, err = pcall(function()
                local mode = SelectedVoteMode
                if state.mode ~= mode then state = freshState(mode) end

                local label = findModeLabel(mode)
                if label then
                    state.lastSeen = os.clock()
                    if state.label ~= label then
                        state.label = label
                        state.card = findCard(label)
                        state.step = 0
                        state.done = false
                        state.plan = buildPlan(mode)
                        state.baseline = readCount(state.card)
                        voteLog("нашёл карточку '" .. mode .. "': " .. state.card:GetFullName() .. " | счётчик: " .. tostring(state.baseline))
                        if dumpsDone < 2 then
                            dumpsDone = dumpsDone + 1
                            dumpCard(label, state.card)
                        end
                    end
                    if state.done then return end

                    local card = state.card
                    local cnt = readCount(card)
                    if state.step > 0 and cnt and state.baseline and cnt > state.baseline then
                        state.done = true
                        voteLog("голос засчитан, счётчик: " .. cnt)
                        return
                    end
                    if os.clock() - state.lastAct < 2 then return end
                    if state.step >= #state.plan then
                        state.done = true
                        voteLog("все способы испробованы, голос не засчитан")
                        return
                    end

                    state.step = state.step + 1
                    state.lastAct = os.clock()
                    local acted = doAction(state.plan[state.step], mode, label, card)
                    if acted then
                        -- без счётчика проверить результат нельзя, поэтому не повторяем
                        if state.baseline == nil then state.done = true end
                    else
                        state.lastAct = os.clock() - 2 -- сразу переходим к следующему способу
                    end
                    return
                end

                -- карточки не видно: окно закрыто, сбрасываем состояние
                if os.clock() - state.lastSeen > 2 then
                    state.label, state.card, state.step, state.done = nil, nil, 0, false
                end

                -- запасной путь: угадать Remote по названию, если открыто окно голосования
                local play = CoolPlr.PlayerGui:FindFirstChild("Play")
                local main = play and play:FindFirstChild("Main")
                local menuOpen = main and main:IsA("GuiObject") and isReallyVisible(main)
                if menuOpen and os.clock() - lastRemote > 2 then
                    local remote = findVoteRemote()
                    if remote then
                        lastRemote = os.clock()
                        voteLog("карточка не найдена, шлю голос через " .. remote:GetFullName())
                        if remote:IsA("RemoteEvent") then
                            remote:FireServer(mode)
                        else
                            task.spawn(function() pcall(function() remote:InvokeServer(mode) end) end)
                        end
                    end
                else
                    voteLog("жду окно голосования (карточка '" .. mode .. "' не найдена)")
                end
            end)
            if not ok then
                voteLog("ошибка: " .. tostring(err))
            end
        end
    end
end)

local cachedZone = nil
task.spawn(function()
    while true do
        task.wait(2)
        if AutoReadyTurn and (not cachedZone or not cachedZone:IsDescendantOf(workspace)) then
            cachedZone = nil
            local maps = workspace:FindFirstChild("Maps") or workspace:FindFirstChild("Map")
            local targetFolder = maps or workspace
            for _, v in pairs(targetFolder:GetChildren()) do
                if v:IsA("BasePart") and (v.Name:lower():find("ready") or v.Name:lower():find("zone")) then
                    cachedZone = v; break
                end
            end
            if not cachedZone then
                for _, v in pairs(workspace:GetDescendants()) do
                    if v:IsA("BasePart") and (v.Name:lower():find("ready") or v.Name:lower():find("zone")) then
                        cachedZone = v; break
                    end
                end
            end
        end
    end
end)

task.spawn(function()
    local wasOut = nil   -- были ли мы вне матча в прошлую проверку (nil = ещё не знаем)
    local endTime = nil  -- когда матч закончился (или когда включили, уже будучи в лобби)
    local done = true    -- телепорт после этого окончания уже сделан
    while true do
        task.wait(0.5)
        if not AutoReadyTurn then
            wasOut, endTime, done = nil, nil, true
        else
            local out = ItemPriority.paused   -- наблюдение после проигрыша, лобби или экран победы/поражения
            if wasOut == nil then
                -- включили, когда уже вне матча: считаем, что он только что закончился
                if out then endTime = tick(); done = false end
            elseif out and not wasOut then
                -- матч закончился (проигрыш или победа)
                endTime = tick(); done = false
            elseif not out then
                -- идёт новый матч: телепорт в зону отменяем
                endTime = nil; done = true
            end
            wasOut = out

            if not done and endTime and tick() - endTime >= ReadyCfg.delay then
                if cachedZone and cachedZone:IsDescendantOf(workspace) and not (ItemPriority.busy or TitanFarm.busy) then
                    local hrp = CoolPlr.Character and CoolPlr.Character:FindFirstChild("HumanoidRootPart")
                    if hrp and (cachedZone.Position - hrp.Position).Magnitude <= ReadyCfg.maxDist then
                        local angle = math.random() * math.pi * 2
                        local offset = math.random() * 3
                        hrp.CFrame = CFrame.new(cachedZone.Position + Vector3.new(math.cos(angle) * offset, 3, math.sin(angle) * offset))
                        hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                        done = true   -- один раз после матча
                        endTime = nil
                    end
                end
            end
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(0.1)
        local canFire = true
        if ItemPriority.busy or TitanFarm.busy then
            -- режим подбора: умения не чаще, чем раз в skillInterval секунд (0 = совсем не жать)
            local iv = ItemPriority.skillInterval or 0
            canFire = iv > 0 and (tick() - ItemPriority.lastPickupSkill >= iv)
            if canFire then ItemPriority.lastPickupSkill = tick() end
        end
        if AutoKeyTurn and canFire then
            for keyName, isEnabled in pairs(SelectedKeys) do
                if isEnabled and not (tick() < ItemPriority.keyBusyUntil and ItemPriority.keyBusyName == keyName:upper()) then
                    pcall(function()
                        local keyCode = Enum.KeyCode[keyName:upper()]
                        VIM:SendKeyEvent(true, keyCode, false, game)
                        task.wait(0.02)
                        VIM:SendKeyEvent(false, keyCode, false, game)
                    end)
                end
            end
        end
    end
end)

local function applyESP(model)
    if not model:FindFirstChild("EspHighlight") then
        local hl = Instance.new("Highlight")
        hl.Name = "EspHighlight"; hl.Parent = model
        hl.FillColor = Color3.fromRGB(255, 0, 0); hl.OutlineColor = Color3.new(1, 1, 1)
        hl.FillTransparency = 0.5; hl.OutlineTransparency = 0; hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    end
end

task.spawn(function()
    while task.wait(1) do
        if EspTurn then
            for _, obj in pairs(workspace:GetDescendants()) do
                if obj:IsA("Model") and obj.Name:lower():find("skibidi") then
                    applyESP(obj)
                end
            end
        else
            for _, obj in pairs(workspace:GetDescendants()) do
                local hl = obj:FindFirstChild("EspHighlight")
                if hl then hl:Destroy() end
            end
        end
    end
end)

-- Экран выбора языка с эпичной анимацией взрыва/раширения
local SplashOverlay = Instance.new("Frame", Gui)
SplashOverlay.Size = UDim2.new(1, 0, 1, 0)
SplashOverlay.BackgroundColor3 = Color3.fromRGB(5, 5, 8)
SplashOverlay.BackgroundTransparency = 0.1
SplashOverlay.ZIndex = 100

local ImageFrame = Instance.new("ImageLabel", SplashOverlay)
ImageFrame.Size = UDim2.new(0, 420, 0, 310)
ImageFrame.Position = UDim2.new(0.5, -210, 0.5, -155)
ImageFrame.BackgroundTransparency = 1
ImageFrame.Image = getAsset(IMAGE_URL)
ImageFrame.ScaleType = Enum.ScaleType.Fit
ImageFrame.ZIndex = 101

local QuestionText = Instance.new("TextLabel", ImageFrame)
QuestionText.Size = UDim2.new(1, 0, 0, 60)
QuestionText.Position = UDim2.new(0, 0, 0, 0)
QuestionText.BackgroundTransparency = 1
QuestionText.Text = "WHICH ONE WILL YOU CHOOSE?\nWHO ARE YOU, WARRIOR?"
QuestionText.TextColor3 = Color3.fromRGB(245, 245, 255)
QuestionText.Font = Enum.Font.GothamBold
QuestionText.TextSize = 13
QuestionText.ZIndex = 102

local BlueBtn = Instance.new("TextButton", SplashOverlay)
BlueBtn.Size = UDim2.new(0, 150, 0, 70)
BlueBtn.Position = UDim2.new(0.5, -230, 0.5, 40)
BlueBtn.BackgroundColor3 = Color3.fromRGB(0, 140, 220)
BlueBtn.BackgroundTransparency = 0.2
BlueBtn.Text = "🇷🇺 РУССКИЙ"
BlueBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
BlueBtn.Font = Enum.Font.GothamBold
BlueBtn.TextSize = 14
BlueBtn.ZIndex = 103
Instance.new("UICorner", BlueBtn).CornerRadius = UDim.new(0, 12)
local BlueStroke = Instance.new("UIStroke", BlueBtn)
BlueStroke.Color = Color3.fromRGB(0, 210, 255)
BlueStroke.Thickness = 1.5

local RedBtn = Instance.new("TextButton", SplashOverlay)
RedBtn.Size = UDim2.new(0, 150, 0, 70)
RedBtn.Position = UDim2.new(0.5, 80, 0.5, 40)
RedBtn.BackgroundColor3 = Color3.fromRGB(220, 40, 60)
RedBtn.BackgroundTransparency = 0.2
RedBtn.Text = "🇬🇧 ENGLISH"
RedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
RedBtn.Font = Enum.Font.GothamBold
RedBtn.TextSize = 14
RedBtn.ZIndex = 103
Instance.new("UICorner", RedBtn).CornerRadius = UDim.new(0, 12)
local RedStroke = Instance.new("UIStroke", RedBtn)
RedStroke.Color = Color3.fromRGB(255, 100, 120)
RedStroke.Thickness = 1.5

-- Главный интерфейс
local Main = Instance.new("Frame", Gui)
Main.Size = UDim2.new(0, 530, 0, 380)
Main.Position = UDim2.new(0.5, -265, 0.5, -190)
Main.BackgroundColor3 = Color3.fromRGB(13, 14, 18)
Main.BackgroundTransparency = 0 
Main.ClipsDescendants = false
Main.Visible = false
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 16)

local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Color = Color3.fromRGB(35, 38, 52)
MainStroke.Thickness = 1.5

makeDraggable(Main, Main)

local MainGradient = Instance.new("UIGradient", Main)
MainGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 22, 32)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(14, 15, 20)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 11, 14))
})
MainGradient.Rotation = 60

local OpenBtn = Instance.new("TextButton", Gui)
OpenBtn.Size = UDim2.new(0, 220, 0, 32)
OpenBtn.Position = UDim2.new(0.5, -110, 0, 12)
OpenBtn.BackgroundColor3 = Color3.fromRGB(15, 17, 24)
OpenBtn.BackgroundTransparency = 0.15
OpenBtn.Text = "⚡ " .. HUB_NAME .. " (" .. HUB_VERSION .. ")"
OpenBtn.TextColor3 = Color3.fromRGB(235, 240, 255)
OpenBtn.Font = Enum.Font.GothamBold
OpenBtn.TextSize = 13
OpenBtn.Visible = false
Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(1, 0)

local OpenStroke = Instance.new("UIStroke", OpenBtn)
OpenStroke.Color = Color3.fromRGB(0, 180, 255)
OpenStroke.Thickness = 1.5
OpenStroke.Transparency = 0.3

makeDraggable(OpenBtn, OpenBtn)

local TopBar = Instance.new("Frame", Main)
TopBar.Size = UDim2.new(1, 0, 0, 48)
TopBar.BackgroundTransparency = 1

local Logo = Instance.new("TextLabel", TopBar)
Logo.Size = UDim2.new(0, 32, 0, 32)
Logo.Position = UDim2.new(0, 14, 0, 8)
Logo.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
Logo.Text = "⚡"
Logo.TextColor3 = Color3.fromRGB(255, 255, 255)
Logo.Font = Enum.Font.GothamBold
Logo.TextSize = 16
Instance.new("UICorner", Logo).CornerRadius = UDim.new(0, 8)

local HubTitle = Instance.new("TextLabel", TopBar)
HubTitle.Size = UDim2.new(0, 300, 1, 0)
HubTitle.Position = UDim2.new(0, 54, 0, 0)
HubTitle.BackgroundTransparency = 1
HubTitle.Text = HUB_NAME .. " (" .. HUB_VERSION .. ")"
HubTitle.TextColor3 = Color3.fromRGB(245, 245, 255)
HubTitle.Font = Enum.Font.GothamBold
HubTitle.TextSize = 13
HubTitle.TextXAlignment = Enum.TextXAlignment.Left

local CloseBtn = Instance.new("TextButton", TopBar)
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -38, 0, 10)
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 55, 75)
CloseBtn.BackgroundTransparency = 0.85
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 90, 105)
CloseBtn.Font = Enum.Font.SourceSansBold
CloseBtn.TextSize = 15
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 8)

local Sep = Instance.new("Frame", Main)
Sep.Size = UDim2.new(1, -28, 0, 2)
Sep.Position = UDim2.new(0, 14, 0, 52)
Sep.BackgroundColor3 = Color3.fromRGB(0, 80, 255)
Sep.BorderSizePixel = 0
Instance.new("UICorner", Sep).CornerRadius = UDim.new(1, 0)

-- Система тем
local CurrentTheme = "Синяя"
local activeThemeColor = Color3.fromRGB(0, 140, 220)
local activeThemeCyan = Color3.fromRGB(0, 210, 255)

local InfoStrokeGlobalRef = nil
local ActiveTabIndicatorRef = nil
local IndicatorStrokeRef = nil
local allStyledButtons = {}
local allStyledStrokes = {}
local allScrollFrames = {}

local function updateThemeColors()
    if CurrentTheme == "Зеленая" then
        activeThemeColor = Color3.fromRGB(0, 180, 80)
        activeThemeCyan = Color3.fromRGB(50, 255, 120)
    elseif CurrentTheme == "Фиолетовая" then
        activeThemeColor = Color3.fromRGB(130, 40, 220)
        activeThemeCyan = Color3.fromRGB(190, 100, 255)
    else 
        activeThemeColor = Color3.fromRGB(0, 140, 220)
        activeThemeCyan = Color3.fromRGB(0, 210, 255)
    end
    
    Sep.BackgroundColor3 = activeThemeColor
    OpenStroke.Color = activeThemeCyan
    Logo.BackgroundColor3 = activeThemeColor
    
    if ActiveTabIndicatorRef then ActiveTabIndicatorRef.BackgroundColor3 = activeThemeColor end
    if IndicatorStrokeRef then IndicatorStrokeRef.Color = activeThemeCyan end
    if InfoStrokeGlobalRef then InfoStrokeGlobalRef.Color = activeThemeCyan end
    
    for _, scroll in ipairs(allScrollFrames) do scroll.ScrollBarImageColor3 = activeThemeCyan end
    for _, btn in ipairs(allStyledButtons) do
        if btn:GetAttribute("IsActive") then btn.BackgroundColor3 = activeThemeColor end
    end
end

local clock = 0
RunService.Heartbeat:Connect(function(dt)
    clock = clock + dt * 2
    local alpha = (math.sin(clock) + 1) / 2
    Sep.BackgroundColor3 = activeThemeColor:Lerp(activeThemeCyan, alpha)
    
    -- Логика автофарма
    if Turn and not ItemPriority.busy and not TitanFarm.busy and CoolPlr.Character and CoolPlr.Character:FindFirstChild("HumanoidRootPart") and CoolPlr.Character:FindFirstChildOfClass("Humanoid") and CoolPlr.Character.Humanoid.Health > 0 then
        local t = nil; local liv = workspace:FindFirstChild("Living")
        if liv then 
            for _, m in pairs(liv:GetChildren()) do 
                if m:FindFirstChild("Humanoid") and m.Humanoid.Health > 0 and m:FindFirstChild("AI") then 
                    t = m 
                    break 
                end 
            end 
        end
        
        if t and t:FindFirstChild("HumanoidRootPart") then 
            if not WaitingForFarm then 
                WaitingForFarm = true
                EnemyDetectedTime = tick() 
            end 
            if tick() - EnemyDetectedTime >= FarmDelay then 
                CoolPlr.Character.HumanoidRootPart.CFrame = t.HumanoidRootPart.CFrame * CFrame.new(0, 0, 4) 
            end 
        else 
            WaitingForFarm = false 
        end
    else 
        WaitingForFarm = false 
    end

    if AttackTurn and not AttackDebounce and not ItemPriority.busy and not TitanFarm.busy then 
        AttackDebounce = true
        VIM:SendMouseButtonEvent(0, 0, 0, true, game, 0)
        task.wait(0.05)
        VIM:SendMouseButtonEvent(0, 0, 0, false, game, 0)
        task.delay(0.5, function() AttackDebounce = false end) 
    end
end)

local Sidebar = Instance.new("Frame", Main)
Sidebar.Size = UDim2.new(0, 135, 1, -64)
Sidebar.Position = UDim2.new(0, 14, 0, 60)
Sidebar.BackgroundTransparency = 1
Sidebar.ClipsDescendants = false
Sidebar.ZIndex = 5

local ContentFolder = Instance.new("Frame", Main)
ContentFolder.Size = UDim2.new(1, -173, 1, -64)
ContentFolder.Position = UDim2.new(0, 158, 0, 60)
ContentFolder.BackgroundTransparency = 1
ContentFolder.ClipsDescendants = true 
ContentFolder.ZIndex = 5

local ActiveTabIndicator = Instance.new("Frame", Sidebar)
ActiveTabIndicator.Size = UDim2.new(1, 0, 0, 34)
ActiveTabIndicator.Position = UDim2.new(0, 0, 0, 0)
ActiveTabIndicator.BackgroundColor3 = Color3.fromRGB(0, 150, 230)
ActiveTabIndicator.ZIndex = 1
ActiveTabIndicatorRef = ActiveTabIndicator
Instance.new("UICorner", ActiveTabIndicator).CornerRadius = UDim.new(0, 9)

local IndicatorStroke = Instance.new("UIStroke", ActiveTabIndicator)
IndicatorStroke.Color = Color3.fromRGB(0, 210, 255)
IndicatorStroke.Thickness = 1.2
IndicatorStroke.Transparency = 0.3
IndicatorStrokeRef = IndicatorStroke

local tabs = {}
local tabPages = {}
local tabButtonsList = {}
local currentActiveBtn = nil
local isAnimating = false

local function createPage(key, isSettings)
    local page = Instance.new("ScrollingFrame", ContentFolder)
    page.ScrollingEnabled = true
    page.ScrollBarThickness = 2
    page.ScrollBarImageColor3 = Color3.fromRGB(0, 180, 255)
    table.insert(allScrollFrames, page)
    
    local list = Instance.new("UIListLayout", page)
    list.Padding = UDim.new(0, 8)
    list.SortOrder = Enum.SortOrder.LayoutOrder
    
    list:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.new(0, 0, 0, list.AbsoluteContentSize.Y + 40)
    end)
    
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.ClipsDescendants = false
    page.ZIndex = 6
    
    tabPages[key] = page
    return page
end

local function animateLiquidTo(targetButton, key)
    if currentActiveBtn == targetButton or isAnimating then return end
    isAnimating = true
    currentActiveBtn = targetButton

    for k, p in pairs(tabPages) do p.Visible = (k == key) end

    for _, btn in ipairs(tabs) do
        local isCurrent = (btn == targetButton)
        TS:Create(btn, TweenInfo.new(0.25), {
            TextColor3 = isCurrent and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(130, 135, 155)
        }):Play()
    end

    local targetY = targetButton.Position.Y.Offset

    TS:Create(ActiveTabIndicator, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.new(0.65, 0, 0, 38),
        Position = UDim2.new(0.175, 0, 0, ActiveTabIndicator.Position.Y.Offset - 2)
    }):Play()

    task.wait(0.08)

    TS:Create(ActiveTabIndicator, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.175, 0, 0, targetY - 2)
    }):Play()

    task.wait(0.12)

    local expandTween = TS:Create(ActiveTabIndicator, TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(1, 0, 0, 34),
        Position = UDim2.new(0, 0, 0, targetY)
    })
    expandTween:Play()
    
    expandTween.Completed:Connect(function() isAnimating = false end)
end

local function createTab(key, index, isSettings)
    local tab = Instance.new("TextButton", Sidebar)
    tab.Size = UDim2.new(1, 0, 0, 34)
    tab.BackgroundTransparency = 1
    tab.TextColor3 = (index == 1) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(130, 135, 155)
    tab.Font = Enum.Font.GothamSemibold
    tab.TextSize = 12
    tab.ZIndex = 7
    
    local posY = (index - 1) * 40
    tab.Position = UDim2.new(0, 0, 0, posY)

    local page = createPage(key, isSettings)

    if index == 1 then
        currentActiveBtn = tab
        ActiveTabIndicator.Position = UDim2.new(0, 0, 0, posY)
        page.Visible = true
    end

    table.insert(tabs, tab)
    tabButtonsList[key] = tab

    tab.MouseButton1Click:Connect(function() animateLiquidTo(tab, key) end)
    return page
end

local infoPage = createTab("tabInfo", 1, false)
local farmPage = createTab("tabFarm", 2, false)
local visualPage = createTab("tabVisuals", 3, false)
local votePage = createTab("tabVote", 4, false)
local itemsPage = createTab("tabItems", 5, false)
local titansPage = createTab("tabTitans", 6, false)
local settingsPage = createTab("tabSettings", 7, true)

local InfoBox = Instance.new("Frame", infoPage)
InfoBox.Size = UDim2.new(1, -6, 0, 0)
InfoBox.AutomaticSize = Enum.AutomaticSize.Y
InfoBox.BackgroundColor3 = Color3.fromRGB(21, 23, 31)
InfoBox.ZIndex = 6
InfoBox.LayoutOrder = 1
Instance.new("UICorner", InfoBox).CornerRadius = UDim.new(0, 12)
local InfoPad = Instance.new("UIPadding", InfoBox)
InfoPad.PaddingTop = UDim.new(0, 12)
InfoPad.PaddingBottom = UDim.new(0, 12)
InfoPad.PaddingLeft = UDim.new(0, 12)
InfoPad.PaddingRight = UDim.new(0, 12)
local InfoStroke = Instance.new("UIStroke", InfoBox)
InfoStroke.Color = Color3.fromRGB(0, 180, 255)
InfoStroke.Thickness = 1.2
InfoStroke.Transparency = 0.4
InfoStrokeGlobalRef = InfoStroke

local InfoTextLabel = Instance.new("TextLabel", InfoBox)
InfoTextLabel.Size = UDim2.new(1, 0, 0, 0)
InfoTextLabel.AutomaticSize = Enum.AutomaticSize.Y
InfoTextLabel.BackgroundTransparency = 1
InfoTextLabel.TextColor3 = Color3.fromRGB(215, 225, 245)
InfoTextLabel.Font = Enum.Font.GothamMedium
InfoTextLabel.TextSize = 13
InfoTextLabel.ZIndex = 7
InfoTextLabel.TextXAlignment = Enum.TextXAlignment.Left
InfoTextLabel.TextYAlignment = Enum.TextYAlignment.Top
InfoTextLabel.TextWrapped = true

local function createStyledBtn(parent)
    local b = Instance.new("TextButton", parent)
    b.Size = UDim2.new(1, -6, 0, 40)
    b.BackgroundColor3 = Color3.fromRGB(21, 23, 31)
    b.TextColor3 = Color3.fromRGB(190, 195, 210)
    b.Font = Enum.Font.GothamSemibold
    b.TextSize = 13
    b.ZIndex = 8
    b.TextXAlignment = Enum.TextXAlignment.Left
    b:SetAttribute("IsActive", false)
    
    table.insert(allStyledButtons, b)
    
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
    local str = Instance.new("UIStroke", b)
    str.Color = Color3.fromRGB(35, 38, 52)
    str.Thickness = 1
    table.insert(allStyledStrokes, str)
    
    Instance.new("UIPadding", b).PaddingLeft = UDim.new(0, 15)
    
    b.MouseEnter:Connect(function()
        TS:Create(str, TweenInfo.new(0.2), {Color = activeThemeCyan}):Play()
        if not b:GetAttribute("IsActive") then
            TS:Create(b, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(28, 31, 43)}):Play()
        end
    end)
    
    b.MouseLeave:Connect(function()
        TS:Create(str, TweenInfo.new(0.2), {Color = Color3.fromRGB(35, 38, 52)}):Play()
        if not b:GetAttribute("IsActive") then
            TS:Create(b, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(21, 23, 31)}):Play()
        end
    end)
    return b
end

local AutoBtnSelectorMain = createStyledBtn(farmPage)
AutoBtnSelectorMain.LayoutOrder = 1

local AutoBtnScroll = Instance.new("ScrollingFrame", farmPage)
AutoBtnScroll.Size = UDim2.new(1, -6, 0, 0)
AutoBtnScroll.BackgroundColor3 = Color3.fromRGB(21, 23, 31)
AutoBtnScroll.Visible = false
AutoBtnScroll.ZIndex = 50
AutoBtnScroll.BorderSizePixel = 0
AutoBtnScroll.ScrollBarThickness = 3
AutoBtnScroll.ScrollBarImageColor3 = Color3.fromRGB(0, 180, 255)
AutoBtnScroll.CanvasSize = UDim2.new(0, 0, 0, 500)
AutoBtnScroll.LayoutOrder = 2
table.insert(allScrollFrames, AutoBtnScroll)

Instance.new("UICorner", AutoBtnScroll).CornerRadius = UDim.new(0, 10)
local scrollListLayout = Instance.new("UIListLayout", AutoBtnScroll)
scrollListLayout.Padding = UDim.new(0, 4)

local function createKeyToggle(keyName)
    local btn = Instance.new("TextButton", AutoBtnScroll)
    btn.Size = UDim2.new(1, -6, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(28, 31, 43)
    btn.TextColor3 = Color3.fromRGB(200, 205, 220)
    local L = Langs[CurrentLang] or Langs["English"]
    btn.Text = (L.KeyPrefix or "  Клавиша: [") .. keyName:upper() .. "]"
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 12
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.ZIndex = 51
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    
    keyButtonsMap[keyName] = btn
    
    local function applyVisual() 
        btn.BackgroundColor3 = SelectedKeys[keyName] and activeThemeColor or Color3.fromRGB(28, 31, 43)
        btn.TextColor3 = SelectedKeys[keyName] and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 205, 220)
    end
    btn.MouseButton1Click:Connect(function() 
        SelectedKeys[keyName] = not SelectedKeys[keyName]
        applyVisual() 
    end)
end

for _, k in ipairs({"X", "T", "F", "H", "Y", "G", "v", "B", "Z", "R", "E", "Q", "U", "C"}) do 
    createKeyToggle(k) 
end

local autoBtnOpen = false
AutoBtnSelectorMain.MouseButton1Click:Connect(function()
    autoBtnOpen = not autoBtnOpen
    if autoBtnOpen then 
        AutoBtnScroll.Visible = true
        TS:Create(AutoBtnScroll, TweenInfo.new(0.2), {Size = UDim2.new(1, -6, 0, 150)}):Play()
    else 
        TS:Create(AutoBtnScroll, TweenInfo.new(0.2), {Size = UDim2.new(1, -6, 0, 0)}):Play()
        task.wait(0.2)
        if not autoBtnOpen then AutoBtnScroll.Visible = false end 
    end
end)

local AutoKeyTriggerB = createStyledBtn(farmPage); AutoKeyTriggerB.LayoutOrder = 3
local TpB = createStyledBtn(farmPage); TpB.LayoutOrder = 4
local AtkB = createStyledBtn(farmPage); AtkB.LayoutOrder = 5
local ReadyB = createStyledBtn(farmPage); ReadyB.LayoutOrder = 6

-- строка с названием и полем для числа
local function makeNumberRow(parent, order, initial, minV, maxV, onChange)
    local current = initial
    local row = Instance.new("Frame", parent)
    row.Size = UDim2.new(1, -6, 0, 40)
    row.BackgroundColor3 = Color3.fromRGB(21, 23, 31)
    row.LayoutOrder = order
    row.ZIndex = 8
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 10)
    local rowStroke = Instance.new("UIStroke", row)
    rowStroke.Color = Color3.fromRGB(35, 38, 52)
    rowStroke.Thickness = 1

    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(0.66, 0, 1, 0)
    lbl.Position = UDim2.new(0, 15, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3 = Color3.fromRGB(190, 195, 210)
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 9

    local box = Instance.new("TextBox", row)
    box.Size = UDim2.new(0.24, 0, 0, 28)
    box.Position = UDim2.new(0.72, 0, 0.5, -14)
    box.BackgroundColor3 = Color3.fromRGB(28, 31, 43)
    box.TextColor3 = Color3.fromRGB(255, 255, 255)
    box.PlaceholderText = "0"
    box.Font = Enum.Font.GothamSemibold
    box.TextSize = 13
    box.ClearTextOnFocus = false
    box.Text = tostring(initial)
    box.ZIndex = 9
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)

    box.FocusLost:Connect(function()
        local n = tonumber(box.Text)
        if n then
            current = math.clamp(n, minV, maxV)
            onChange(current)
        end
        box.Text = tostring(current)
    end)
    return lbl
end

local ReadyIntLbl = makeNumberRow(farmPage, 7, ReadyCfg.delay, 0, 600, function(v) ReadyCfg.delay = v end)
ReadyCfg.refresh = function()
    ReadyIntLbl.Text = (CurrentLang == "Русский") and "Авто готовность: ждать после матча (сек)" or "Auto ready: wait after match (sec)"
end
ReadyCfg.refresh()

-- ===== ИНВЕНТАРЬ: если предмет оказался в руках, убираем его =====
local InvB = createStyledBtn(itemsPage); InvB.LayoutOrder = 1

-- ===== АВТО ПОДБОР (нажатие E / зажим E) + ПРИОРИТЕТ ПРЕДМЕТОВ =====
local PickB = createStyledBtn(itemsPage); PickB.LayoutOrder = 2
local PickModeB = createStyledBtn(itemsPage); PickModeB.LayoutOrder = 3
local ItemFlyB = createStyledBtn(itemsPage); ItemFlyB.LayoutOrder = 4
local ItemAllB = createStyledBtn(itemsPage); ItemAllB.LayoutOrder = 5
local ItemDumpB = createStyledBtn(itemsPage); ItemDumpB.LayoutOrder = 6
local ItemContainer = Instance.new("ScrollingFrame", itemsPage)
ItemContainer.Size = UDim2.new(1, -6, 0, 240)
ItemContainer.BackgroundTransparency = 1
ItemContainer.ScrollBarThickness = 4
ItemContainer.ScrollBarImageColor3 = Color3.fromRGB(0, 180, 255)
ItemContainer.ZIndex = 8
ItemContainer.CanvasSize = UDim2.new(0, 0, 0, 0)
ItemContainer.AutomaticCanvasSize = Enum.AutomaticSize.Y
ItemContainer.LayoutOrder = 8
table.insert(allScrollFrames, ItemContainer)

-- строка статуса предметов
do
    local statusRow = Instance.new("Frame", itemsPage)
    statusRow.Size = UDim2.new(1, -6, 0, 36)
    statusRow.BackgroundColor3 = Color3.fromRGB(21, 23, 31)
    statusRow.LayoutOrder = 0
    statusRow.ZIndex = 8
    Instance.new("UICorner", statusRow).CornerRadius = UDim.new(0, 10)
    local statusStroke = Instance.new("UIStroke", statusRow)
    statusStroke.Color = Color3.fromRGB(35, 38, 52)
    statusStroke.Thickness = 1
    local statusLbl = Instance.new("TextLabel", statusRow)
    statusLbl.Size = UDim2.new(1, -24, 1, 0)
    statusLbl.Position = UDim2.new(0, 12, 0, 0)
    statusLbl.BackgroundTransparency = 1
    statusLbl.TextColor3 = Color3.fromRGB(0, 200, 255)
    statusLbl.Font = Enum.Font.GothamSemibold
    statusLbl.TextSize = 12
    statusLbl.TextXAlignment = Enum.TextXAlignment.Left
    statusLbl.TextTruncate = Enum.TextTruncate.AtEnd
    statusLbl.ZIndex = 9
    ItemPriority.setStatus = function(txt)
        statusLbl.Text = (CurrentLang == "Русский" and "Предметы: " or "Items: ") .. txt
    end
    ItemPriority.setStatus("-")
end

-- список переключателей предметов
do
    local layout = Instance.new("UIListLayout", ItemContainer)
    layout.Padding = UDim.new(0, 6)
    local itemButtons = {}

    local function paint(b, on)
        b:SetAttribute("IsActive", on)
        TS:Create(b, TweenInfo.new(0.15), {
            BackgroundColor3 = on and activeThemeColor or Color3.fromRGB(21, 23, 31),
            TextColor3 = on and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(190, 195, 210),
        }):Play()
    end

    for _, it in ipairs(ItemPriority.db) do
        local b = createStyledBtn(ItemContainer)
        itemButtons[it.id] = b
        b.MouseButton1Click:Connect(function()
            ItemPriority.enabled[it.id] = not ItemPriority.enabled[it.id]
            ItemPriority.refreshUI()
        end)
    end

    local SkillLbl = makeNumberRow(itemsPage, 7, ItemPriority.skillInterval, 0, 600, function(v) ItemPriority.skillInterval = v end)

    ItemPriority.refreshUI = function()
        local ru = (CurrentLang == "Русский")
        SkillLbl.Text = ru and "Умения при подборе: раз в (сек)" or "Skills while picking: every (sec)"
        for _, it in ipairs(ItemPriority.db) do
            local b = itemButtons[it.id]
            local on = ItemPriority.enabled[it.id]
            b.Text = (on and "✅ " or "⬜ ") .. (ru and it.ru or it.en)
            paint(b, on)
        end
        ItemFlyB.Text = (ru and "ПРИОРИТЕТ ПРЕДМЕТОВ" or "ITEM PRIORITY") .. ": " .. (ItemPriority.on and "ON" or "OFF")
        paint(ItemFlyB, ItemPriority.on)
        ItemAllB.Text = ru and "ВКЛЮЧИТЬ / ВЫКЛЮЧИТЬ ВСЕ ПРЕДМЕТЫ" or "TOGGLE ALL ITEMS"
        ItemDumpB.Text = ru and "ПРЕДМЕТЫ В МИРЕ → КОНСОЛЬ (F9)" or "WORLD ITEMS → CONSOLE (F9)"
    end

    ItemFlyB.MouseButton1Click:Connect(function()
        ItemPriority.on = not ItemPriority.on
        ItemPriority.refreshUI()
    end)
    ItemAllB.MouseButton1Click:Connect(function()
        local anyOff = false
        for _, it in ipairs(ItemPriority.db) do
            if not ItemPriority.enabled[it.id] then anyOff = true end
        end
        for _, it in ipairs(ItemPriority.db) do ItemPriority.enabled[it.id] = anyOff end
        ItemPriority.refreshUI()
    end)
    ItemDumpB.MouseButton1Click:Connect(function()
        if ItemPriority.dump then
            local ok, err = pcall(ItemPriority.dump)
            if not ok then warn("[ItemPriority] " .. tostring(err)) end
        end
    end)
    ItemPriority.refreshUI()
end

task.spawn(function()
    -- Если нужно подбирать (авто-подбор) только определённое, впиши слова из текста подсказки: {"pick", "take"}
    -- Пусто = подбирать любую подсказку "E" в зоне досягаемости.
    local PickupKeywords = {}

    local prompts = {}      -- все E-подсказки мира
    ItemPriority.prompts = prompts
    local cands = {}        -- найденные предметы: объект -> id предмета
    local lastFire = setmetatable({}, { __mode = "k" })
    local seen = setmetatable({}, { __mode = "k" })
    local itemById = {}
    for _, it in ipairs(ItemPriority.db) do itemById[it.id] = it end
    local logCount = 0

    local function norm(str)
        return (tostring(str):lower():gsub("[^%w]", ""))
    end

    -- вне матча (наблюдение после проигрыша или лобби) предметы не трогаем
    task.spawn(function()
        local words = {
            spectating = "spectating", stopspectate = "spectating", gacha = "lobby",
            victory = "end", defeat = "end", gameover = "end", missionfailed = "end",
            missioncomplete = "end", missioncompleted = "end", youwin = "end", youlose = "end",
        }
        while true do
            task.wait(0.5)
            local why = ""
            pcall(function()
                local pg = CoolPlr:FindFirstChild("PlayerGui")
                if not pg then return end
                for _, d in ipairs(pg:GetDescendants()) do
                    if (d:IsA("TextLabel") or d:IsA("TextButton")) and not d:IsDescendantOf(Gui) then
                        local w = words[norm(d.Text)]
                        if w and isReallyVisible(d) then
                            why = w
                            return
                        end
                    end
                end
            end)
            ItemPriority.paused = (why ~= "")
            ItemPriority.pausedWhy = why
        end
    end)

    -- к какому предмету относится набор строк (побеждает самое длинное совпавшее слово)
    local function classify(strings)
        local bestId, bestLen = nil, 0
        for _, str in ipairs(strings) do
            if str ~= "" then
                for _, it in ipairs(ItemPriority.db) do
                    for _, k in ipairs(it.keys) do
                        if #k > bestLen and str:find(k, 1, true) then
                            bestId, bestLen = it.id, #k
                        end
                    end
                end
            end
        end
        return bestId
    end

    local function promptPos(p)
        local par = p.Parent
        if not par then return nil end
        if par:IsA("BasePart") then return par.Position end
        if par:IsA("Attachment") then return par.WorldPosition end
        if par:IsA("Model") then return par:GetPivot().Position end
        return nil
    end

    local function itemPos(inst)
        if inst:IsA("ProximityPrompt") then return promptPos(inst) end
        if inst:IsA("BasePart") then return inst.Position end
        if inst:IsA("Model") then return inst:GetPivot().Position end
        return nil
    end

    -- новый предмет в мире: считаем его «появившимся», если рядом (8 стадов) нет живого такого же
    local function countSpawn(inst, id)
        local pos = itemPos(inst)
        if not pos then return end
        for other, oid in pairs(cands) do
            if other ~= inst and oid == id and other.Parent then
                local op = itemPos(other)
                if op and (op - pos).Magnitude <= 8 then return end
            end
        end
        Stats.recordSpawn(id)
    end

    local function consider(inst)
        pcall(function()
            local id
            if inst:IsA("ProximityPrompt") then
                local par = inst.Parent
                local mdl = inst:FindFirstAncestorOfClass("Model")
                id = classify({
                    norm(inst.ActionText), norm(inst.ObjectText),
                    norm(par and par.Name or ""),
                    norm(par and par.Parent and par.Parent.Name or ""),
                    norm(mdl and mdl.Name or ""),
                })
            elseif inst:IsA("BasePart") or inst:IsA("Model") then
                local liv = workspace:FindFirstChild("Living")
                if liv and inst:IsDescendantOf(liv) then return end
                if CoolPlr.Character and inst:IsDescendantOf(CoolPlr.Character) then return end
                id = classify({ norm(inst.Name) })
            else
                return
            end
            if id then
                if cands[inst] ~= id then
                    local isNew = (cands[inst] == nil)
                    cands[inst] = id
                    if isNew then countSpawn(inst, id) end
                    if logCount < 40 then
                        logCount = logCount + 1
                        print("[ItemPriority] предмет: " .. inst:GetFullName() .. " -> " .. itemById[id].en)
                    end
                end
            else
                cands[inst] = nil
            end
        end)
    end

    pcall(function()
        for _, d in ipairs(workspace:GetDescendants()) do
            if d:IsA("ProximityPrompt") then prompts[d] = true end
            consider(d)
        end
    end)
    workspace.DescendantAdded:Connect(function(d)
        if d:IsA("ProximityPrompt") then prompts[d] = true end
        consider(d)
    end)
    local lastLoot = {}
    workspace.DescendantRemoving:Connect(function(d)
        local id = cands[d]
        if id and not ItemPriority.paused then
            pcall(function()
                local char = CoolPlr.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                local pos = itemPos(d)
                -- предмет пропал рядом с нами: считаем подобранным (дубли за секунду не считаем)
                if hrp and pos and (pos - hrp.Position).Magnitude <= 25 and tick() - (lastLoot[id] or 0) > 1 then
                    lastLoot[id] = tick()
                    Stats.recordLoot(id)
                end
            end)
        end
        prompts[d] = nil
        cands[d] = nil
    end)

    -- текст подсказок может появиться позже, поэтому периодически перепроверяем
    task.spawn(function()
        while true do
            task.wait(2)
            for p in pairs(prompts) do consider(p) end
        end
    end)

    local function keyDown(kc) VIM:SendKeyEvent(true, kc, false, game) end
    local function keyUp(kc) VIM:SendKeyEvent(false, kc, false, game) end

    -- single = true: сделать только первый способ (для открытия магазина, чтобы не открыть и сразу закрыть)
    local function doPickup(p, single)
        local holdTime = math.max(p.HoldDuration, 0)
        local kc = p.KeyboardKeyCode
        if kc == Enum.KeyCode.Unknown then kc = Enum.KeyCode.E end
        ItemPriority.keyBusyName = kc.Name
        ItemPriority.keyBusyUntil = tick() + holdTime + 3

        local steps
        if PickupHoldMode then
            steps = { "hold", "keyhold", "fire", "keytap" }
        else
            steps = { "fire", "keytap", "hold", "keyhold" }
        end
        if single then steps = { steps[1] } end

        for _, st in ipairs(steps) do
            if st == "fire" then
                if fireproximityprompt then pcall(fireproximityprompt, p) end
            elseif st == "keytap" then
                keyDown(kc)
                task.wait(0.06)
                keyUp(kc)
            elseif st == "hold" then
                pcall(function()
                    p:InputHoldBegin()
                    task.wait(holdTime + 0.1)
                    p:InputHoldEnd()
                end)
            else
                keyDown(kc)
                task.wait(holdTime + 0.2)
                keyUp(kc)
            end
            task.wait(0.35)
            if not (p.Parent and p.Enabled) then return true end
        end
        return false
    end

    ItemPriority.promptPos = promptPos
    ItemPriority.doPickup = doPickup

    -- список найденного в консоль (F9)
    ItemPriority.dump = function()
        local counts, total, promptCount = {}, 0, 0
        for _, id in pairs(cands) do
            counts[id] = (counts[id] or 0) + 1
            total = total + 1
        end
        for _ in pairs(prompts) do promptCount = promptCount + 1 end
        print("[ItemPriority] найдено предметов: " .. total .. " | E-подсказок в мире: " .. promptCount)
        for id, n in pairs(counts) do
            print("  " .. (itemById[id] and itemById[id].en or id) .. " x" .. n)
        end
        local shown = 0
        for p in pairs(prompts) do
            if shown >= 40 then break end
            shown = shown + 1
            print(string.format("  prompt: %s | '%s' '%s' -> %s", p:GetFullName(), p.ActionText, p.ObjectText, tostring(cands[p] or "-")))
        end
    end

    -- ПРИОРИТЕТ №1: лететь к включённым предметам, фарм врагов в это время стоит
    task.spawn(function()
        local curTarget, arriveTime, picking = nil, nil, false
        local lastTry = 0
        local lastStatus = 0
        local flightStart = 0
        local pickLogs = 0
        local function nameOf(inst)
            local id = cands[inst]
            local it = id and itemById[id]
            if not it then return "?" end
            return (CurrentLang == "Русский") and it.ru or it.en
        end
        local function status(txt)
            if tick() - lastStatus > 0.3 then
                lastStatus = tick()
                ItemPriority.setStatus(txt)
            end
        end

        -- у врагов есть своя E-подсказка ("смыть"), и E попадал в неё вместо предмета.
        -- Пока подбираем, прячем их у себя (только на нашей стороне), потом возвращаем.
        local suppressed = {}
        local lastSuppress = 0
        local suppLogs = 0
        local function suppressEnemyPrompts()
            local liv = workspace:FindFirstChild("Living")
            if not liv then return end
            local n = 0
            for p in pairs(prompts) do
                if p.Parent and p.Enabled and p:IsDescendantOf(liv) then
                    suppressed[p] = true
                    p.Enabled = false
                    n = n + 1
                end
            end
            if n > 0 and suppLogs < 10 then
                suppLogs = suppLogs + 1
                print("[ItemPriority] отключил E-подсказки врагов на время подбора: " .. n)
            end
        end
        local function restoreEnemyPrompts()
            for p in pairs(suppressed) do
                suppressed[p] = nil
                if p.Parent then p.Enabled = true end
            end
        end
        local blacklist = setmetatable({}, { __mode = "k" })
        while true do
            local dt = RunService.Heartbeat:Wait()
            local char = CoolPlr.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local worked = false
            if ItemPriority.paused then
                curTarget, arriveTime = nil, nil
                if ItemPriority.on then
                    status((CurrentLang == "Русский" and "пауза: вне матча (" or "paused: not in a match (") .. ItemPriority.pausedWhy .. ")")
                end
            elseif not ItemPriority.on then
                status("-")
            end

            if ItemPriority.on and hrp and hum and hum.Health > 0 and not ItemPriority.paused then
                pcall(function()
                    local target = curTarget
                    if target and not (target:IsDescendantOf(workspace) and cands[target] and ItemPriority.enabled[cands[target]]) then
                        target = nil
                    end
                    if not target then
                        local bestDist
                        local now = tick()
                        for inst, id in pairs(cands) do
                            if ItemPriority.enabled[id] and inst:IsDescendantOf(workspace) and (blacklist[inst] or 0) < now then
                                local pos = itemPos(inst)
                                if pos then
                                    local d = (pos - hrp.Position).Magnitude
                                    if d <= ItemPriority.maxDist and (not bestDist or d < bestDist) then target, bestDist = inst, d end
                                end
                            end
                        end
                        arriveTime = nil
                    end
                    if target and target ~= curTarget then flightStart = tick() end
                    curTarget = target
                    if not target then
                        status(CurrentLang == "Русский" and "предметов рядом нет" or "no items nearby")
                        return
                    end
                    if tick() - flightStart > 25 then
                        -- слишком долго лететь: пропускаем предмет на минуту
                        blacklist[target] = tick() + 60
                        curTarget = nil
                        return
                    end

                    local pos = itemPos(target)
                    if not pos then cands[target] = nil; curTarget = nil; return end
                    worked = true

                    local isPrompt = target:IsA("ProximityPrompt")
                    local reach = isPrompt and math.max(math.min(target.MaxActivationDistance * 0.25, 3), 1.2) or 1.5
                    local delta = pos - hrp.Position
                    local dist = delta.Magnitude
                    if dist <= 60 and tick() - lastSuppress > 0.5 then
                        lastSuppress = tick()
                        suppressEnemyPrompts()
                    end
                    if dist > reach then
                        status((CurrentLang == "Русский" and "лечу к: " or "flying to: ") .. nameOf(target) .. " (" .. math.floor(dist) .. ")")
                        local step = math.min(dist - reach, ItemPriority.speed * dt)
                        hrp.CFrame = hrp.CFrame + delta.Unit * step
                        hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                        arriveTime = nil
                    else
                        hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                        arriveTime = arriveTime or tick()
                        status((CurrentLang == "Русский" and "подбираю: " or "picking up: ") .. nameOf(target))
                        if isPrompt and not picking and tick() - lastTry > 0.7 then
                            lastTry = tick()
                            picking = true
                            task.spawn(function()
                                local okp, res = pcall(doPickup, target)
                                picking = false
                                if pickLogs < 30 then
                                    pickLogs = pickLogs + 1
                                    print("[ItemPriority] попытка подбора " .. nameOf(target) .. " -> " .. tostring(okp and res))
                                end
                            end)
                        end
                        if tick() - arriveTime > 6 then
                            -- не подобрали за 3 секунды: пропускаем этот предмет на 20 секунд
                            blacklist[target] = tick() + 20
                            curTarget = nil
                            arriveTime = nil
                        end
                    end
                end)
            end
            if not worked then restoreEnemyPrompts() end
            ItemPriority.busy = worked
        end
    end)

    -- обычный авто-подбор: берём всё, что в зоне досягаемости
    while true do
        task.wait(0.25)
        if AutoPickupTurn then
            pcall(function()
                local char = CoolPlr.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end

                local best, bestDist
                local now = tick()
                for p in pairs(prompts) do
                    if p.Parent and p.Enabled and not p:IsDescendantOf(char) and (now - (lastFire[p] or 0)) > 1.5 then
                        local pos = promptPos(p)
                        if pos then
                            local dist = (pos - hrp.Position).Magnitude
                            if dist <= p.MaxActivationDistance then
                                local okFilter = true
                                if #PickupKeywords > 0 then
                                    okFilter = false
                                    local text = (p.ActionText .. " " .. p.ObjectText .. " " .. (p.Parent and p.Parent.Name or "")):lower()
                                    for _, k in ipairs(PickupKeywords) do
                                        if text:find(tostring(k):lower(), 1, true) then okFilter = true end
                                    end
                                end
                                if okFilter and (not bestDist or dist < bestDist) then best, bestDist = p, dist end
                            end
                        end
                    end
                end

                if best then
                    lastFire[best] = tick()
                    if not seen[best] then
                        seen[best] = true
                        print("[AutoPickup] " .. best:GetFullName() .. " | текст: '" .. best.ActionText .. "' '" .. best.ObjectText .. "' | зажим: " .. best.HoldDuration)
                    end
                    doPickup(best)
                end
            end)
        end
    end
end)

-- ===== ТИТАН-ФАРМ: вкладка и логика =====
do
    local function norm(str)
        return (tostring(str):lower():gsub("[^%w]", ""))
    end

    local function paint(b, on)
        b:SetAttribute("IsActive", on)
        TS:Create(b, TweenInfo.new(0.15), {
            BackgroundColor3 = on and activeThemeColor or Color3.fromRGB(21, 23, 31),
            TextColor3 = on and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(190, 195, 210),
        }):Play()
    end

    -- ---------- интерфейс ----------
    local TitanB = createStyledBtn(titansPage); TitanB.LayoutOrder = 1
    local TitanTypeB = createStyledBtn(titansPage); TitanTypeB.LayoutOrder = 2

    local function createNumberRow(order, initial, minV, maxV, onChange)
        local current = initial
        local row = Instance.new("Frame", titansPage)
        row.Size = UDim2.new(1, -6, 0, 40)
        row.BackgroundColor3 = Color3.fromRGB(21, 23, 31)
        row.LayoutOrder = order
        row.ZIndex = 8
        Instance.new("UICorner", row).CornerRadius = UDim.new(0, 10)
        local rowStroke = Instance.new("UIStroke", row)
        rowStroke.Color = Color3.fromRGB(35, 38, 52)
        rowStroke.Thickness = 1

        local lbl = Instance.new("TextLabel", row)
        lbl.Size = UDim2.new(0.58, 0, 1, 0)
        lbl.Position = UDim2.new(0, 15, 0, 0)
        lbl.BackgroundTransparency = 1
        lbl.TextColor3 = Color3.fromRGB(190, 195, 210)
        lbl.Font = Enum.Font.GothamSemibold
        lbl.TextSize = 13
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.ZIndex = 9

        local box = Instance.new("TextBox", row)
        box.Size = UDim2.new(0.32, 0, 0, 28)
        box.Position = UDim2.new(0.66, 0, 0.5, -14)
        box.BackgroundColor3 = Color3.fromRGB(28, 31, 43)
        box.TextColor3 = Color3.fromRGB(255, 255, 255)
        box.PlaceholderText = "0"
        box.Font = Enum.Font.GothamSemibold
        box.TextSize = 13
        box.ClearTextOnFocus = false
        box.Text = tostring(initial)
        box.ZIndex = 9
        Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)

        box.FocusLost:Connect(function()
            local n = tonumber(box.Text)
            if n then
                current = math.clamp(n, minV, maxV)
                onChange(current)
            end
            box.Text = tostring(current)
        end)
        return lbl
    end

    local PriceLbl = createNumberRow(3, TitanFarm.price, 0, 100000000, function(v) TitanFarm.price = v end)
    local SpecLbl = createNumberRow(4, TitanFarm.specialPrice, 0, 100000000, function(v) TitanFarm.specialPrice = v end)
    local ReserveLbl = createNumberRow(5, TitanFarm.reserve, 0, 100000000, function(v) TitanFarm.reserve = v end)

    local statusRow = Instance.new("Frame", titansPage)
    statusRow.Size = UDim2.new(1, -6, 0, 40)
    statusRow.BackgroundColor3 = Color3.fromRGB(21, 23, 31)
    statusRow.LayoutOrder = 6
    statusRow.ZIndex = 8
    Instance.new("UICorner", statusRow).CornerRadius = UDim.new(0, 10)
    local statusStroke = Instance.new("UIStroke", statusRow)
    statusStroke.Color = Color3.fromRGB(35, 38, 52)
    statusStroke.Thickness = 1
    local statusLbl = Instance.new("TextLabel", statusRow)
    statusLbl.Size = UDim2.new(1, -24, 1, 0)
    statusLbl.Position = UDim2.new(0, 12, 0, 0)
    statusLbl.BackgroundTransparency = 1
    statusLbl.TextColor3 = Color3.fromRGB(0, 200, 255)
    statusLbl.Font = Enum.Font.GothamSemibold
    statusLbl.TextSize = 12
    statusLbl.TextXAlignment = Enum.TextXAlignment.Left
    statusLbl.TextTruncate = Enum.TextTruncate.AtEnd
    statusLbl.ZIndex = 9

    local DiagB = createStyledBtn(titansPage); DiagB.LayoutOrder = 7

    local infoRow = Instance.new("Frame", titansPage)
    infoRow.Size = UDim2.new(1, -6, 0, 215)
    infoRow.BackgroundColor3 = Color3.fromRGB(21, 23, 31)
    infoRow.LayoutOrder = 8
    infoRow.ZIndex = 8
    Instance.new("UICorner", infoRow).CornerRadius = UDim.new(0, 10)
    local infoLbl = Instance.new("TextLabel", infoRow)
    infoLbl.Size = UDim2.new(1, -24, 1, -16)
    infoLbl.Position = UDim2.new(0, 12, 0, 8)
    infoLbl.BackgroundTransparency = 1
    infoLbl.TextColor3 = Color3.fromRGB(170, 176, 195)
    infoLbl.Font = Enum.Font.Gotham
    infoLbl.TextSize = 12
    infoLbl.TextWrapped = true
    infoLbl.TextXAlignment = Enum.TextXAlignment.Left
    infoLbl.TextYAlignment = Enum.TextYAlignment.Top
    infoLbl.ZIndex = 9

    local INFO_RU = "Цены по вики (магазин-вертолёт, очки P):\n"
        .. "• Titan Request: 2 200\n"
        .. "• Special Titan Request: 7 000\n"
        .. "• Пули для дробовика: 100\n"
        .. "Улучшения титанов (MIS):\n"
        .. "• UTSM: Better Core Management 4 500, Core Improvement 2 000, Jetpack Upgrade 2 000\n"
        .. "• UTTV: Shield 2 000, Astro Arm 2 500, Better Core Management 2 000, Better Energy Control 2 000\n"
        .. "Вертолёт появляется на первых 5 волнах и затем каждые 5 волн. Цены могли измениться, их можно поменять выше.\n"
        .. "Чтобы скрипт запомнил покупку, один раз купи Titan Request вручную."
    local INFO_EN = "Prices from the wiki (helicopter shop, P points):\n"
        .. "• Titan Request: 2,200\n"
        .. "• Special Titan Request: 7,000\n"
        .. "• Shotgun bullets: 100\n"
        .. "Titan upgrades (MIS):\n"
        .. "• UTSM: Better Core Management 4,500, Core Improvement 2,000, Jetpack Upgrade 2,000\n"
        .. "• UTTV: Shield 2,000, Astro Arm 2,500, Better Core Management 2,000, Better Energy Control 2,000\n"
        .. "The helicopter appears for the first 5 waves and then every 5 waves. Prices may have changed, edit them above.\n"
        .. "To let the script learn the purchase, buy one Titan Request manually."

    TitanFarm.refreshUI = function()
        local ru = (CurrentLang == "Русский")
        TitanB.Text = (ru and "ТИТАН-ФАРМ (АВТО ПОКУПКА)" or "TITAN FARM (AUTO BUY)") .. ": " .. (TitanFarm.on and "ON" or "OFF")
        paint(TitanB, TitanFarm.on)
        TitanTypeB.Text = (ru and "ЗАПРОС: " or "REQUEST: ") .. (TitanFarm.special and (ru and "СПЕЦИАЛЬНЫЙ" or "SPECIAL") or (ru and "ОБЫЧНЫЙ" or "NORMAL"))
        PriceLbl.Text = ru and "Цена Titan Request" or "Titan Request price"
        SpecLbl.Text = ru and "Цена Special Request" or "Special Request price"
        ReserveLbl.Text = ru and "Оставлять в запасе" or "Keep in reserve"
        DiagB.Text = ru and "ДИАГНОСТИКА → КОНСОЛЬ (F9)" or "DIAGNOSTICS → CONSOLE (F9)"
        infoLbl.Text = ru and INFO_RU or INFO_EN
        statusLbl.Text = (ru and "Статус: " or "Status: ") .. (TitanFarm.status ~= "" and TitanFarm.status or "-")
    end
    TitanFarm.setStatus = function(txt)
        TitanFarm.status = txt
        statusLbl.Text = (CurrentLang == "Русский" and "Статус: " or "Status: ") .. txt
    end

    TitanB.MouseButton1Click:Connect(function()
        TitanFarm.on = not TitanFarm.on
        if not TitanFarm.on then TitanFarm.setStatus("-") end
        TitanFarm.refreshUI()
    end)
    TitanTypeB.MouseButton1Click:Connect(function()
        TitanFarm.special = not TitanFarm.special
        TitanFarm.refreshUI()
    end)
    TitanFarm.refreshUI()

    -- ---------- деньги ----------
    local MONEY_NAMES = { points = true, point = true, p = true, cash = true, money = true, coins = true, coin = true, mig = true, mis = true, credits = true, balance = true }

    local function parseNumber(text)
        local t = tostring(text):lower():gsub(",", ""):gsub("%s", "")
        local num, suf = t:match("([%d%.]+)([kmb]?)")
        num = tonumber(num)
        if not num then return nil end
        local mult = ({ k = 1000, m = 1000000, b = 1000000000 })[suf] or 1
        return num * mult
    end

    local getter, lastScan = nil, 0
    local function money(force)
        if getter then
            local ok, v = pcall(getter)
            if ok and type(v) == "number" then return v end
            getter = nil
        end
        if not force and tick() - lastScan < 3 then return nil end
        lastScan = tick()

        local ls = CoolPlr:FindFirstChild("leaderstats")
        if ls then
            for _, v in ipairs(ls:GetChildren()) do
                if v:IsA("ValueBase") and MONEY_NAMES[norm(v.Name)] and type(v.Value) == "number" then
                    getter = function() return v.Value end
                    TitanFarm.moneySource = "leaderstats." .. v.Name
                    return v.Value
                end
            end
        end
        for name, val in pairs(CoolPlr:GetAttributes()) do
            if MONEY_NAMES[norm(name)] and type(val) == "number" then
                getter = function() return CoolPlr:GetAttribute(name) end
                TitanFarm.moneySource = "attribute " .. name
                return val
            end
        end
        local pg = CoolPlr:FindFirstChild("PlayerGui")
        if pg then
            for _, d in ipairs(pg:GetDescendants()) do
                if d:IsA("TextLabel") and not d:IsDescendantOf(Gui) then
                    local nm = norm(d.Name)
                    local pn = d.Parent and norm(d.Parent.Name) or ""
                    if (MONEY_NAMES[nm] or MONEY_NAMES[pn]) and parseNumber(d.Text) then
                        getter = function() return parseNumber(d.Text) end
                        TitanFarm.moneySource = "HUD " .. d:GetFullName()
                        return parseNumber(d.Text)
                    end
                end
            end
        end
        return nil
    end

    -- ---------- вертолёт ----------
    local function findHelicopter()
        local prompts = ItemPriority.prompts
        local char = CoolPlr.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not (prompts and hrp and ItemPriority.promptPos) then return nil end
        local liv = workspace:FindFirstChild("Living")

        local function search(words)
            local best, bestD
            for p in pairs(prompts) do
                if p.Parent and not (liv and p:IsDescendantOf(liv)) then
                    local par = p.Parent
                    local mdl = p:FindFirstAncestorOfClass("Model")
                    local strs = {
                        norm(p.ActionText), norm(p.ObjectText), norm(par.Name),
                        norm(par.Parent and par.Parent.Name or ""), norm(mdl and mdl.Name or ""),
                    }
                    local hit = false
                    for _, str in ipairs(strs) do
                        for _, w in ipairs(words) do
                            if str:find(w, 1, true) then hit = true end
                        end
                    end
                    if hit then
                        local pos = ItemPriority.promptPos(p)
                        if pos then
                            local d = (pos - hrp.Position).Magnitude
                            if not bestD or d < bestD then best, bestD = p, d end
                        end
                    end
                end
            end
            return best
        end
        return search({ "heli" }) or search({ "shop" })
    end

    local function flyToPrompt(p)
        local startT = tick()
        while TitanFarm.on and tick() - startT < 40 do
            local dt = RunService.Heartbeat:Wait()
            local char = CoolPlr.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if not hrp or not p.Parent then return false end
            local pos = ItemPriority.promptPos(p)
            if not pos then return false end
            local reach = math.max(math.min(p.MaxActivationDistance * 0.6, 8), 2.5)
            local delta = pos - hrp.Position
            local dist = delta.Magnitude
            if dist <= reach then
                hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                return true
            end
            local step = math.min(dist - reach, ItemPriority.speed * dt)
            hrp.CFrame = hrp.CFrame + delta.Unit * step
            hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        end
        return false
    end

    -- ---------- покупка ----------
    local function buttonForLabel(label)
        local cur = label
        for _ = 1, 4 do
            if not cur or not cur:IsA("GuiObject") then break end
            if cur:IsA("GuiButton") then return cur end
            local b = cur:FindFirstChildWhichIsA("GuiButton", true)
            if b and isReallyVisible(b) then return b end
            cur = cur.Parent
        end
        return nil
    end

    local function findShopButton(kind)
        local want = (kind == "special") and "specialtitanrequest" or "titanrequest"
        local pg = CoolPlr:FindFirstChild("PlayerGui")
        if not pg then return nil end
        for _, d in ipairs(pg:GetDescendants()) do
            if not d:IsDescendantOf(Gui) and isReallyVisible(d) then
                local hit = false
                if d:IsA("TextLabel") or d:IsA("TextButton") then
                    hit = (norm(d.Text) == want)
                end
                if not hit and d:IsA("GuiButton") then
                    hit = (norm(d.Name) == want)
                end
                if hit then
                    local b = buttonForLabel(d)
                    if b then return b end
                end
            end
        end
        return nil
    end

    local function replayBuy(kind)
        local rec = TitanFarm.learnedBuy[kind]
        if not rec or not rec.remote or not rec.remote:IsDescendantOf(game) then return false end
        if rec.method == "FireServer" then
            rec.remote:FireServer(table.unpack(rec.args, 1, rec.args.n))
        else
            task.spawn(function() pcall(function() rec.remote:InvokeServer(table.unpack(rec.args, 1, rec.args.n)) end) end)
        end
        return true
    end

    -- одна покупка: сначала запомненный Remote, потом кнопка в магазине (кнопка вызывается, затем клик мышью)
    local function buyOnce(kind)
        local before = money()
        local function bought()
            task.wait(0.7)
            local after = money()
            if before and after then return after < before end
            return true -- деньги не читаются: считаем, что получилось
        end

        if replayBuy(kind) and bought() then return true end

        local btn = findShopButton(kind)
        if btn then
            if fireSignals(btn) and bought() then return true end
            if isOnScreen(btn) then
                realClick(btn)
                if bought() then return true end
                vimClick(btn)
                if bought() then return true end
            end
        end
        return false
    end

    -- ---------- использование ----------
    local function findRequestTool(kind)
        local bp = CoolPlr:FindFirstChildOfClass("Backpack")
        for _, container in ipairs({ CoolPlr.Character, bp }) do
            if container then
                for _, t in ipairs(container:GetChildren()) do
                    if t:IsA("Tool") then
                        local k = norm(t.Name)
                        if k:find("titanrequest", 1, true) then
                            local isSpecial = k:find("special", 1, true) ~= nil
                            if (kind == "special") == isSpecial then return t end
                        end
                    end
                end
            end
        end
        return nil
    end

    local function useTool(tool)
        local char = CoolPlr.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        TitanFarm.using = true
        TitanFarm.setStatus(CurrentLang == "Русский" and "использую запрос" or "using request")
        if tool.Parent ~= char then
            hum:EquipTool(tool)
            task.wait(0.25)
        end
        pcall(function() tool:Activate() end)
        task.wait(0.3)
        if tool.Parent == char then
            local vp = workspace.CurrentCamera.ViewportSize
            VIM:SendMouseButtonEvent(vp.X / 2, vp.Y / 2, 0, true, game, 0)
            task.wait(0.05)
            VIM:SendMouseButtonEvent(vp.X / 2, vp.Y / 2, 0, false, game, 0)
            task.wait(0.4)
        end
        if not tool.Parent then Stats.add("used", 1) end
        pcall(function() hum:UnequipTools() end)
        TitanFarm.using = false
    end

    -- ---------- диагностика ----------
    TitanFarm.dump = function()
        print("[TitanFarm] === ДИАГНОСТИКА ===")
        local m = money(true)
        print("деньги: " .. tostring(m) .. " | источник: " .. tostring(TitanFarm.moneySource))
        local ls = CoolPlr:FindFirstChild("leaderstats")
        if ls then
            for _, v in ipairs(ls:GetChildren()) do
                if v:IsA("ValueBase") then print("  leaderstats." .. v.Name .. " = " .. tostring(v.Value)) end
            end
        else
            print("  leaderstats: нет")
        end
        for name, val in pairs(CoolPlr:GetAttributes()) do
            print("  атрибут " .. name .. " = " .. tostring(val))
        end
        local heli = findHelicopter()
        print("вертолёт/магазин: " .. (heli and heli:GetFullName() or "не найден"))
        print("запомнено покупок: normal=" .. tostring(TitanFarm.learnedBuy.normal ~= nil) .. ", special=" .. tostring(TitanFarm.learnedBuy.special ~= nil))
        print("кнопка Titan Request в интерфейсе: " .. (findShopButton("normal") and findShopButton("normal"):GetFullName() or "не видна"))
        local pg = CoolPlr:FindFirstChild("PlayerGui")
        local shown = 0
        if pg then
            for _, d in ipairs(pg:GetDescendants()) do
                if shown >= 30 then break end
                if (d:IsA("TextLabel") or d:IsA("TextButton")) and not d:IsDescendantOf(Gui) and isReallyVisible(d) then
                    local k = norm(d.Text)
                    if k:find("titan", 1, true) or k:find("request", 1, true) or k:find("buy", 1, true) then
                        shown = shown + 1
                        print("  GUI: " .. d:GetFullName() .. " | '" .. d.Text .. "'")
                    end
                end
            end
        end
    end
    DiagB.MouseButton1Click:Connect(function()
        local ok, err = pcall(TitanFarm.dump)
        if not ok then warn("[TitanFarm] " .. tostring(err)) end
    end)

    -- ---------- главный цикл ----------
    task.spawn(function()
        local lastVisit, lastUse = 0, setmetatable({}, { __mode = "k" })
        while true do
            task.wait(0.5)
            if not TitanFarm.on then
                TitanFarm.busy = false
            else
                local ru = (CurrentLang == "Русский")
                local ok, err = pcall(function()
                    if ItemPriority.paused then
                        TitanFarm.busy = false
                        TitanFarm.setStatus(ru and "пауза: вне матча" or "paused: not in a match")
                        return
                    end
                    local kind = TitanFarm.special and "special" or "normal"
                    local price = TitanFarm.special and TitanFarm.specialPrice or TitanFarm.price
                    local need = price + TitanFarm.reserve

                    -- 1) сначала используем уже купленные запросы
                    local tool = findRequestTool(kind)
                    if tool and tick() - (lastUse[tool] or 0) > 5 then
                        lastUse[tool] = tick()
                        useTool(tool)
                        return
                    end

                    -- 2) копим
                    local m = money()
                    if m and m < need then
                        TitanFarm.setStatus((ru and "копим: " or "saving: ") .. math.floor(m) .. " / " .. need)
                        return
                    end

                    -- 3) ждём вертолёт
                    local heli = findHelicopter()
                    if not heli then
                        TitanFarm.setStatus((ru and "жду вертолёт" or "waiting for helicopter") .. (m and (" (" .. math.floor(m) .. ")") or ""))
                        return
                    end
                    if tick() - lastVisit < 12 then return end
                    lastVisit = tick()

                    -- 4) летим и покупаем
                    TitanFarm.busy = true
                    TitanFarm.setStatus(ru and "лечу к вертолёту" or "flying to helicopter")
                    if flyToPrompt(heli) then
                        TitanFarm.setStatus(ru and "открываю магазин" or "opening shop")
                        ItemPriority.doPickup(heli, true)
                        task.wait(0.8)
                        local count = 0
                        for _ = 1, 10 do
                            local mm = money()
                            if mm and mm < need then break end
                            TitanFarm.setStatus((ru and "покупаю, куплено: " or "buying, bought: ") .. count)
                            if not buyOnce(kind) then break end
                            count = count + 1
                            if not mm then break end -- деньги не читаются: не знаем, на сколько хватит
                            task.wait(0.4)
                        end
                        if count > 0 then
                            lastVisit = tick() - 9
                            Stats.add("bought", count)
                        end
                        TitanFarm.setStatus((ru and "куплено запросов: " or "requests bought: ") .. count)
                    end
                    TitanFarm.busy = false
                end)
                if not ok then
                    TitanFarm.busy = false
                    warn("[TitanFarm] " .. tostring(err))
                end
            end
        end
    end)
end

-- ===== СТАТИСТИКА: время работы, убийства, валюта, добыча =====
do
    local HttpService = game:GetService("HttpService")
    local FILE = "VaisHub_stats.json"

    local function norm(str)
        return (tostring(str):lower():gsub("[^%w]", ""))
    end
    local function newBucket()
        return { time = 0, kills = 0, bought = 0, used = 0, money = {}, loot = {}, spawn = {} }
    end
    Stats.session = newBucket()
    Stats.total = newBucket()

    -- загрузка накопленного за всё время
    if isfile and readfile then
        pcall(function()
            if isfile(FILE) then
                local data = HttpService:JSONDecode(readfile(FILE))
                local t = Stats.total
                t.time = tonumber(data.time) or 0
                t.kills = tonumber(data.kills) or 0
                t.bought = tonumber(data.bought) or 0
                t.used = tonumber(data.used) or 0
                if type(data.money) == "table" then
                    for k, v in pairs(data.money) do t.money[k] = tonumber(v) or 0 end
                end
                if type(data.loot) == "table" then
                    for k, v in pairs(data.loot) do t.loot[k] = tonumber(v) or 0 end
                end
                if type(data.spawn) == "table" then
                    for k, v in pairs(data.spawn) do t.spawn[k] = tonumber(v) or 0 end
                end
            end
        end)
    end
    local function save()
        if writefile then
            pcall(function() writefile(FILE, HttpService:JSONEncode(Stats.total)) end)
        end
    end

    local function bump(field, n)
        Stats.session[field] = Stats.session[field] + n
        Stats.total[field] = Stats.total[field] + n
    end
    local function bumpMoney(name, n)
        Stats.session.money[name] = (Stats.session.money[name] or 0) + n
        Stats.total.money[name] = (Stats.total.money[name] or 0) + n
    end
    Stats.add = function(field, n)
        if Stats.session[field] ~= nil and type(Stats.session[field]) == "number" then bump(field, n or 1) end
    end
    Stats.recordLoot = function(id)
        Stats.session.loot[id] = (Stats.session.loot[id] or 0) + 1
        Stats.total.loot[id] = (Stats.total.loot[id] or 0) + 1
    end
    Stats.recordSpawn = function(id)
        Stats.session.spawn[id] = (Stats.session.spawn[id] or 0) + 1
        Stats.total.spawn[id] = (Stats.total.spawn[id] or 0) + 1
    end

    -- ---------- убийства: смерти врагов (у них есть AI) ----------
    local hooked = setmetatable({}, { __mode = "k" })
    local function watchEnemy(m)
        if hooked[m] then return end
        hooked[m] = true
        task.spawn(function()
            local hum = m:WaitForChild("Humanoid", 5)
            if not hum then return end
            hum.Died:Connect(function()
                if Stats.killsFromGame then return end
                if m:FindFirstChild("AI") then bump("kills", 1) end
            end)
        end)
    end
    task.spawn(function()
        local liv = workspace:WaitForChild("Living", 60)
        if not liv then return end
        for _, m in ipairs(liv:GetChildren()) do watchEnemy(m) end
        liv.ChildAdded:Connect(watchEnemy)
    end)

    -- ---------- валюта: ищем числовые значения игрока ----------
    local EXCLUDE = { level = true, lv = true, rank = true, wave = true, time = true, deaths = true, wins = true }
    local KILLS = { kills = true, kill = true, eliminations = true, takedowns = true }
    local MONEYISH = {
        cash = true, money = true, coins = true, coin = true, points = true, point = true, gems = true, gem = true,
        tokens = true, token = true, cens = true, cen = true, gold = true, credits = true, mig = true, mis = true,
        p = true, currency = true, bucks = true,
    }
    local sources, knownNames = {}, {}

    local function addSource(path, display, getter, kind)
        local nk = norm(display) .. kind
        if sources[path] or knownNames[nk] then return end
        knownNames[nk] = true
        sources[path] = { name = display, get = getter, kind = kind, last = nil }
        if kind == "kills" then Stats.killsFromGame = true end
    end

    local function scanSources()
        local ls = CoolPlr:FindFirstChild("leaderstats")
        if ls then
            for _, v in ipairs(ls:GetChildren()) do
                if v:IsA("ValueBase") and type(v.Value) == "number" then
                    local k = norm(v.Name)
                    if KILLS[k] then
                        addSource("ls." .. v.Name, v.Name, function() return v.Value end, "kills")
                    elseif not EXCLUDE[k] then
                        addSource("ls." .. v.Name, v.Name, function() return v.Value end, "money")
                    end
                end
            end
        end
        local skip = { Backpack = true, PlayerGui = true, PlayerScripts = true, StarterGear = true, leaderstats = true }
        for _, c in ipairs(CoolPlr:GetChildren()) do
            if not skip[c.Name] then
                for _, d in ipairs(c:GetDescendants()) do
                    if d:IsA("ValueBase") and type(d.Value) == "number" and MONEYISH[norm(d.Name)] then
                        addSource("pl." .. d:GetFullName(), d.Name, function() return d.Value end, "money")
                    end
                end
            end
        end
        for name, val in pairs(CoolPlr:GetAttributes()) do
            if type(val) == "number" and MONEYISH[norm(name)] then
                addSource("attr." .. name, name, function() return CoolPlr:GetAttribute(name) end, "money")
            end
        end
    end

    local function sampleSources()
        for _, src in pairs(sources) do
            local ok, v = pcall(src.get)
            if ok and type(v) == "number" then
                if src.last and v > src.last then
                    if src.kind == "kills" then
                        bump("kills", v - src.last)
                    else
                        bumpMoney(src.name, v - src.last)
                    end
                end
                src.last = v
            end
        end
    end

    -- ---------- отображение ----------
    local function fmtNum(n)
        n = math.floor(n + 0.5)
        local a = math.abs(n)
        if a >= 1000000000 then return string.format("%.2fB", n / 1000000000) end
        if a >= 1000000 then return string.format("%.2fM", n / 1000000) end
        if a >= 10000 then return string.format("%.1fk", n / 1000) end
        return tostring(n)
    end
    local function fmtTime(sec)
        sec = math.floor(sec)
        return string.format("%d:%02d:%02d", math.floor(sec / 3600), math.floor((sec % 3600) / 60), sec % 60)
    end
    local function sum(t)
        local n = 0
        for _, v in pairs(t) do n = n + v end
        return n
    end

    local ResetB = createStyledBtn(infoPage)
    ResetB.LayoutOrder = 2
    local resetArm = 0

    local itemNames = {}
    for _, it in ipairs(ItemPriority.db) do itemNames[it.id] = it end

    Stats.render = function()
        local ru = (CurrentLang == "Русский")
        local S, T = Stats.session, Stats.total
        local L = {}
        L[#L + 1] = (ru and "Работает: сессия " or "Uptime: session ") .. fmtTime(S.time) .. (ru and "  |  всего " or "  |  total ") .. fmtTime(T.time)
        L[#L + 1] = ""
        L[#L + 1] = (ru and "Убито врагов: сессия " or "Enemies killed: session ") .. fmtNum(S.kills) .. (ru and "  |  всего " or "  |  total ") .. fmtNum(T.kills)
        L[#L + 1] = ""
        L[#L + 1] = ru and "Получено валюты (сессия | всего):" or "Currency gained (session | total):"
        local names, any = {}, false
        for k in pairs(T.money) do names[k] = true end
        for k in pairs(S.money) do names[k] = true end
        local sorted = {}
        for k in pairs(names) do sorted[#sorted + 1] = k end
        table.sort(sorted)
        for _, k in ipairs(sorted) do
            any = true
            L[#L + 1] = "  " .. k .. ": +" .. fmtNum(S.money[k] or 0) .. "  |  +" .. fmtNum(T.money[k] or 0)
        end
        if not any then
            local hasSrc = next(sources) ~= nil
            L[#L + 1] = hasSrc and (ru and "  пока ничего не получено" or "  nothing gained yet")
                or (ru and "  источник валюты не найден" or "  currency source not found")
        end
        L[#L + 1] = ""
        L[#L + 1] = ru and "Предметы (подобрано/появилось), сессия | всего:" or "Items (picked/spawned), session | total:"
        L[#L + 1] = "  " .. (ru and "Все предметы: " or "All items: ")
            .. fmtNum(sum(S.loot)) .. "/" .. fmtNum(sum(S.spawn)) .. "  |  "
            .. fmtNum(sum(T.loot)) .. "/" .. fmtNum(sum(T.spawn))
        local idset = {}
        for _, m in ipairs({ T.loot, S.loot, T.spawn, S.spawn }) do
            for id in pairs(m) do idset[id] = true end
        end
        local ids = {}
        for id in pairs(idset) do ids[#ids + 1] = id end
        table.sort(ids, function(x, y)
            local nx = itemNames[x] and itemNames[x].en or x
            local ny = itemNames[y] and itemNames[y].en or y
            return nx < ny
        end)
        for _, id in ipairs(ids) do
            local it = itemNames[id]
            local nm = it and (ru and it.ru or it.en) or id
            L[#L + 1] = "  " .. nm .. ": "
                .. (S.loot[id] or 0) .. "/" .. (S.spawn[id] or 0) .. "  |  "
                .. (T.loot[id] or 0) .. "/" .. (T.spawn[id] or 0)
        end
        L[#L + 1] = ""
        L[#L + 1] = (ru and "Титаны: куплено " or "Titans: bought ") .. S.bought .. (ru and ", использовано " or ", used ") .. S.used
            .. (ru and "  (всего " or "  (total ") .. T.bought .. " / " .. T.used .. ")"
        L[#L + 1] = ""
        L[#L + 1] = ru
            and "Враги: все смерти врагов в матче. Появилось: предметы, которые скрипт увидел в мире. Подобрано: те, что исчезли рядом с тобой."
            or "Enemies: all enemy deaths in a match. Spawned: items the script saw in the world. Picked: those that disappeared near you."
        InfoTextLabel.Text = table.concat(L, "\n")

        if tick() - resetArm < 4 then
            ResetB.Text = ru and "НАЖМИ ЕЩЁ РАЗ, ЧТОБЫ СБРОСИТЬ ВСЁ" or "PRESS AGAIN TO RESET EVERYTHING"
        else
            ResetB.Text = ru and "СБРОСИТЬ СТАТИСТИКУ (ЗА ВСЁ ВРЕМЯ)" or "RESET STATS (ALL TIME)"
        end
    end

    ResetB.MouseButton1Click:Connect(function()
        if tick() - resetArm < 4 then
            Stats.session = newBucket()
            Stats.total = newBucket()
            save()
            resetArm = 0
        else
            resetArm = tick()
        end
        Stats.render()
    end)

    task.spawn(function()
        local last, lastSave, lastScan = tick(), tick(), 0
        while true do
            task.wait(1)
            local now = tick()
            local dt = math.min(now - last, 5)
            last = now
            bump("time", dt)
            if now - lastScan > 10 then
                lastScan = now
                pcall(scanSources)
            end
            pcall(sampleSources)
            pcall(Stats.render)
            if now - lastSave > 20 then
                lastSave = now
                save()
            end
        end
    end)
    Stats.render()
end

task.spawn(function()
    local keys = {
        Enum.KeyCode.One, Enum.KeyCode.Two, Enum.KeyCode.Three, Enum.KeyCode.Four, Enum.KeyCode.Five,
        Enum.KeyCode.Six, Enum.KeyCode.Seven, Enum.KeyCode.Eight, Enum.KeyCode.Nine,
    }
    local function pressKey(kc)
        VIM:SendKeyEvent(true, kc, false, game)
        task.wait(0.05)
        VIM:SendKeyEvent(false, kc, false, game)
    end

    while true do
        task.wait(0.3)
        if AutoUnequipTurn and not TitanFarm.using then
            pcall(function()
                local char = CoolPlr.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if not hum then return end
                local tool = char:FindFirstChildOfClass("Tool")
                if not tool then return end

                -- способ 1: стандартное снятие предметов
                hum:UnequipTools()
                task.wait(0.1)
                if tool.Parent ~= char then return end

                -- способ 2: вернуть предмет в рюкзак
                local backpack = CoolPlr:FindFirstChildOfClass("Backpack")
                if backpack then
                    tool.Parent = backpack
                    task.wait(0.1)
                    if tool.Parent ~= char then return end
                end

                -- способ 3: нажать клавишу слота 1..9, как это делает игрок
                for _, kc in ipairs(keys) do
                    if not AutoUnequipTurn then return end
                    pressKey(kc)
                    task.wait(0.15)
                    local now = char:FindFirstChildOfClass("Tool")
                    if not now then return end            -- предмет убран
                    if now ~= tool then                   -- нажали слот другого предмета: переключаем его обратно
                        pressKey(kc)
                        task.wait(0.15)
                        if not char:FindFirstChildOfClass("Tool") then return end
                    end
                end
            end)
        end
    end
end)

local EspB = createStyledBtn(visualPage); EspB.LayoutOrder = 1
local VoteBtn = createStyledBtn(votePage); VoteBtn.LayoutOrder = 1

-- АНТИ-АФК ТЕПЕРЬ В НАСТРОЙКАХ (внизу кнопок настроек)
local AfkBBtn = createStyledBtn(settingsPage); AfkBBtn.LayoutOrder = 10

local VoteModeContainer = Instance.new("ScrollingFrame", votePage)
VoteModeContainer.Size = UDim2.new(1, -6, 0, 240)
VoteModeContainer.BackgroundTransparency = 1
VoteModeContainer.ScrollBarThickness = 4
VoteModeContainer.ScrollBarImageColor3 = Color3.fromRGB(0, 180, 255)
VoteModeContainer.ZIndex = 8
VoteModeContainer.CanvasSize = UDim2.new(0, 0, 0, 0)
VoteModeContainer.AutomaticCanvasSize = Enum.AutomaticSize.Y
VoteModeContainer.LayoutOrder = 2
table.insert(allScrollFrames, VoteModeContainer)

local voteListLayout = Instance.new("UIListLayout", VoteModeContainer)
voteListLayout.Padding = UDim.new(0, 6)

local voteButtonsMap = {}
local rawVoteModes = {"Average", "Hard", "Extreme", "Insane", "Nightmare", "InvasionHoldout", "ZombieAct2", "BattleArmorAct1", "Soundwave", "Halloween", "Normal", "VeryHard", "BossRush", "ThunderStorm", "Zombie", "ZombieV2", "Christmas", "Hell", "DarkDimension", "Astro", "AstroV2"}

for _, mode in pairs(rawVoteModes) do
    local b = createStyledBtn(VoteModeContainer)
    voteButtonsMap[mode] = b
    local localizedName = (VoteModesTranslated[mode] and VoteModesTranslated[mode][CurrentLang]) or mode
    b.Text = "🗳️ " .. localizedName
    
    b.MouseButton1Click:Connect(function()
        SelectedVoteMode = mode
        for _, obj in pairs(VoteModeContainer:GetChildren()) do 
            if obj:IsA("TextButton") then 
                obj:SetAttribute("IsActive", false)
                TS:Create(obj, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(21, 23, 31), TextColor3 = Color3.fromRGB(190, 195, 210)}):Play()
            end 
        end
        b:SetAttribute("IsActive", true)
        TS:Create(b, TweenInfo.new(0.15), {BackgroundColor3 = activeThemeColor, TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
    end)
end

local speedDropdownRef, themeDropdownRef, alphaDropdownRef, langDropdownRef

local function createFixedDropdownSetting(parent, orderIndex, titleText, optionsArray, onSelectCallback)
    local cont = Instance.new("Frame", parent)
    cont.Size = UDim2.new(1, -6, 0, 40)
    cont.BackgroundTransparency = 1
    cont.ZIndex = 8
    cont.LayoutOrder = orderIndex

    local lab = Instance.new("TextLabel", cont)
    lab.Size = UDim2.new(0.4, 0, 1, 0)
    lab.Position = UDim2.new(0, 12, 0, 0)
    lab.BackgroundTransparency = 1
    lab.TextColor3 = Color3.fromRGB(190, 195, 210)
    lab.Font = Enum.Font.GothamSemibold
    lab.TextSize = 13
    lab.ZIndex = 9
    lab.TextXAlignment = Enum.TextXAlignment.Left
    lab.Text = "  " .. titleText

    local btn = Instance.new("TextButton", cont)
    btn.Size = UDim2.new(0.55, 0, 0, 36)
    btn.Position = UDim2.new(0.45, 0, 0, 2)
    btn.BackgroundColor3 = Color3.fromRGB(21, 23, 31)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 13
    btn.ZIndex = 50
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
    local stroke = Instance.new("UIStroke", btn)
    stroke.Color = Color3.fromRGB(35, 38, 52)

    local scroll = Instance.new("ScrollingFrame", btn)
    scroll.Size = UDim2.new(1, 0, 0, 0)
    scroll.Position = UDim2.new(0, 0, 1, 5)
    scroll.BackgroundColor3 = Color3.fromRGB(21, 23, 31)
    scroll.Visible = false
    scroll.ZIndex = 60
    scroll.BorderSizePixel = 0
    scroll.ScrollBarThickness = 3
    scroll.ScrollBarImageColor3 = Color3.fromRGB(0, 180, 255)
    table.insert(allScrollFrames, scroll)
    scroll.CanvasSize = UDim2.new(0, 0, 0, #optionsArray * 36)
    Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 8)
    Instance.new("UIListLayout", scroll).Padding = UDim.new(0, 4)

    for _, optData in ipairs(optionsArray) do
        local optBtn = Instance.new("TextButton", scroll)
        optBtn.Size = UDim2.new(1, -4, 0, 32)
        optBtn.BackgroundColor3 = Color3.fromRGB(28, 31, 43)
        optBtn.TextColor3 = Color3.fromRGB(210, 215, 230)
        optBtn.Text = optData.name
        optBtn.Font = Enum.Font.GothamSemibold
        optBtn.TextSize = 12
        optBtn.ZIndex = 61
        Instance.new("UICorner", optBtn).CornerRadius = UDim.new(0, 6)
        
        optBtn.MouseButton1Click:Connect(function()
            TS:Create(scroll, TweenInfo.new(0.2), {Size = UDim2.new(1, 0, 0, 0)}):Play()
            task.wait(0.2)
            scroll.Visible = false
            onSelectCallback(optData)
        end)
    end

    local isOpenDropdown = false
    btn.MouseButton1Click:Connect(function()
        isOpenDropdown = not isOpenDropdown
        if isOpenDropdown then
            scroll.Visible = true
            local targetH = math.clamp(#optionsArray * 36, 0, 130)
            TS:Create(scroll, TweenInfo.new(0.2), {Size = UDim2.new(1, 0, 0, targetH)}):Play()
        else
            TS:Create(scroll, TweenInfo.new(0.2), {Size = UDim2.new(1, 0, 0, 0)}):Play()
            task.wait(0.2)
            if not isOpenDropdown then scroll.Visible = false end
        end
    end)

    return {Button = btn, Label = lab}
end

local speedOptions = {}
for i = 10, 100, 10 do table.insert(speedOptions, {name = tostring(i), value = i}) end

local themeOptions = {
    {name = "Синяя 🔵", value = "Синяя"},
    {name = "Зеленая 🟢", value = "Зеленая"},
    {name = "Фиолетовая 🟣", value = "Фиолетовая"}
}

local alphaOptions = {
    {name = "1. Непрозрачный", value = 0},
    {name = "2. Чуть виден", value = 0.15},
    {name = "3. Средне", value = 0.3},
    {name = "4. Сильно", value = 0.45},
    {name = "5. Максимум", value = 0.6}
}

local langOptions = {
    {name = "Русский", value = "Русский"},
    {name = "English", value = "English"},
    {name = "Українська", value = "Українська"},
    {name = "Español", value = "Español"},
    {name = "Deutsch", value = "Deutsch"},
    {name = "Français", value = "Français"},
    {name = "Türkçe", value = "Türkçe"}
}

speedDropdownRef = createFixedDropdownSetting(settingsPage, 1, "СКОРОСТЬ", speedOptions, function(opt)
    SelectedSpeed = opt.value
    speedDropdownRef.Button.Text = tostring(opt.value)
    pcall(function()
        if CoolPlr.Character then
            local hum = CoolPlr.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = SelectedSpeed end
        end
    end)
end)
speedDropdownRef.Button.Text = tostring(SelectedSpeed)

themeDropdownRef = createFixedDropdownSetting(settingsPage, 2, "ТЕМА МЕНЮ", themeOptions, function(opt)
    CurrentTheme = opt.value
    themeDropdownRef.Button.Text = opt.name
    updateThemeColors()
    updateUI()
end)
themeDropdownRef.Button.Text = "Синяя 🔵"

alphaDropdownRef = createFixedDropdownSetting(settingsPage, 3, "ПРОЗРАЧНОСТЬ", alphaOptions, function(opt)
    alphaDropdownRef.Button.Text = opt.name
    TS:Create(Main, TweenInfo.new(0.3), {BackgroundTransparency = opt.value}):Play()
end)
alphaDropdownRef.Button.Text = "1. Непрозрачный"

langDropdownRef = createFixedDropdownSetting(settingsPage, 4, "ЯЗЫК", langOptions, function(opt)
    CurrentLang = opt.value
    langDropdownRef.Button.Text = opt.name
    updateUI()
end)
langDropdownRef.Button.Text = "Русский"

function updateUI()
    local L = Langs[CurrentLang] or Langs["English"]
    
    tabButtonsList["tabInfo"].Text = "ℹ️ " .. (CurrentLang == "English" and "Info" or "Инфо")
    tabButtonsList["tabFarm"].Text = L.FarmT
    tabButtonsList["tabVisuals"].Text = L.VisT
    tabButtonsList["tabVote"].Text = L.VoteT
    tabButtonsList["tabItems"].Text = L.ItemsT or "📦 Items"
    tabButtonsList["tabTitans"].Text = L.TitansT or "🚁 Titans"
    tabButtonsList["tabSettings"].Text = L.SettT

    HubTitle.Text = HUB_NAME .. " (" .. HUB_VERSION .. ")"
    Stats.render()

    TpB.Text = L.AFarm .. ": " .. (Turn and "ON" or "OFF")
    AtkB.Text = L.AAtk .. ": " .. (AttackTurn and "ON" or "OFF")
    AutoBtnSelectorMain.Text = L.KeySelector
    AutoKeyTriggerB.Text = L.AutoKeyTrigger .. ": " .. (AutoKeyTurn and "ON" or "OFF")
    ReadyB.Text = L.AReady .. ": " .. (AutoReadyTurn and "ON" or "OFF")
    InvB.Text = (CurrentLang == "Русский" and "ИНВЕНТАРЬ (УБИРАТЬ ИЗ РУК)" or "INVENTORY (AUTO UNEQUIP)") .. ": " .. (AutoUnequipTurn and "ON" or "OFF")
    PickB.Text = (CurrentLang == "Русский" and "АВТО ПОДБОР" or "AUTO PICKUP") .. ": " .. (AutoPickupTurn and "ON" or "OFF")
    PickModeB.Text = (CurrentLang == "Русский" and "РЕЖИМ ПОДБОРА: " or "PICKUP MODE: ") .. (PickupHoldMode and (CurrentLang == "Русский" and "ЗАЖИМ" or "HOLD") or (CurrentLang == "Русский" and "НАЖАТИЕ" or "TAP"))
    EspB.Text = L.ESP .. ": " .. (EspTurn and "ON" or "OFF")
    AfkBBtn.Text = L.AFK .. ": " .. (AfkTurn and "ON" or "OFF")
    VoteBtn.Text = L.AVote .. ": " .. (AutoVoteTurn and "ON" or "OFF")
    
    speedDropdownRef.Label.Text = "  " .. L.SpeedText
    themeDropdownRef.Label.Text = "  " .. L.ThemeText
    alphaDropdownRef.Label.Text = "  " .. L.AlphaText
    langDropdownRef.Label.Text = "  " .. L.Lang
    
    for kName, btnObj in pairs(keyButtonsMap) do
        if btnObj then
            btnObj.Text = (L.KeyPrefix or "  Клавиша: [") .. kName:upper() .. "]"
        end
    end
    
    for _, mode in pairs(rawVoteModes) do
        local btn = voteButtonsMap[mode]
        if btn then
            local localizedName = (VoteModesTranslated[mode] and VoteModesTranslated[mode][CurrentLang]) or mode
            local isSelected = (SelectedVoteMode == mode)
            btn.Text = "🗳️ " .. localizedName
            btn:SetAttribute("IsActive", isSelected)
            if isSelected then
                btn.BackgroundColor3 = activeThemeColor
                btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            else
                btn.BackgroundColor3 = Color3.fromRGB(21, 23, 31)
                btn.TextColor3 = Color3.fromRGB(190, 195, 210)
            end
        end
    end

    local function applyColor(btn, state)
        btn:SetAttribute("IsActive", state)
        if state then
            TS:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = activeThemeColor, TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
        else
            TS:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(21, 23, 31), TextColor3 = Color3.fromRGB(190, 195, 210)}):Play()
        end
    end
    applyColor(TpB, Turn)
    applyColor(AtkB, AttackTurn)
    applyColor(ReadyB, AutoReadyTurn)
    applyColor(InvB, AutoUnequipTurn)
    applyColor(PickB, AutoPickupTurn)
    if ItemPriority.refreshUI then ItemPriority.refreshUI() end
    if TitanFarm.refreshUI then TitanFarm.refreshUI() end
    if ReadyCfg.refresh then ReadyCfg.refresh() end
    applyColor(AutoKeyTriggerB, AutoKeyTurn)
    applyColor(EspB, EspTurn)
    applyColor(AfkBBtn, AfkTurn)
    applyColor(VoteBtn, AutoVoteTurn)
end

TpB.MouseButton1Click:Connect(function() Turn = not Turn; updateUI() end)
AtkB.MouseButton1Click:Connect(function() AttackTurn = not AttackTurn; updateUI() end)
ReadyB.MouseButton1Click:Connect(function() AutoReadyTurn = not AutoReadyTurn; updateUI() end)
InvB.MouseButton1Click:Connect(function() AutoUnequipTurn = not AutoUnequipTurn; updateUI() end)
PickB.MouseButton1Click:Connect(function() AutoPickupTurn = not AutoPickupTurn; updateUI() end)
PickModeB.MouseButton1Click:Connect(function() PickupHoldMode = not PickupHoldMode; updateUI() end)
AutoKeyTriggerB.MouseButton1Click:Connect(function() AutoKeyTurn = not AutoKeyTurn; updateUI() end)
AfkBBtn.MouseButton1Click:Connect(function() AfkTurn = not AfkTurn; updateUI() end)
EspB.MouseButton1Click:Connect(function() EspTurn = not EspTurn; updateUI() end)
VoteBtn.MouseButton1Click:Connect(function() AutoVoteTurn = not AutoVoteTurn; updateUI() end)

-- Эпичная логика выбора языка с анимацией взрыва невыбранного и полетом выбранного в центр меню
local function selectLanguageAndStart(lang, chosenBtn, otherBtn)
    CurrentLang = lang
    langDropdownRef.Button.Text = lang
    updateUI()
    
    -- Невыбранный язык «взрывается» (быстро увеличивается и исчезает)
    TS:Create(otherBtn, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 0, 0, 0),
        Position = otherBtn.Position + UDim2.new(0, 75, 0, 35),
        BackgroundTransparency = 1
    }):Play()
    TS:Create(QuestionText, TweenInfo.new(0.2), {TextTransparency = 1}):Play()
    
    task.wait(0.2)
    
    -- Выбранный летит в самый центр экрана (где появится меню) и расширяется
    local centerPos = UDim2.new(0.5, -75, 0.5, -35)
    local moveTween = TS:Create(chosenBtn, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Position = centerPos,
        Size = UDim2.new(0, 530, 0, 380)
    })
    moveTween:Play()
    
    TS:Create(chosenBtn, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
    TS:Create(ImageFrame, TweenInfo.new(0.3), {ImageTransparency = 1}):Play()
    
    moveTween.Completed:Wait()
    
    -- Плавное появление главного меню
    SplashOverlay:Destroy()
    Main.Visible = true
    Main.Size = UDim2.new(0, 0, 0, 0)
    Main.Position = UDim2.new(0.5, 0, 0.5, 0)
    
    TS:Create(Main, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 530, 0, 380),
        Position = UDim2.new(0.5, -265, 0.5, -190)
    }):Play()
end

BlueBtn.MouseButton1Click:Connect(function() selectLanguageAndStart("Русский", BlueBtn, RedBtn) end)
RedBtn.MouseButton1Click:Connect(function() selectLanguageAndStart("English", RedBtn, BlueBtn) end)

local isOpen = true
local lastPosition = Main.Position
local isToggling = false

local function toggleMain()
    if isToggling then return end
    isToggling = true
    isOpen = not isOpen

    if isOpen then
        Main.Visible = true
        OpenBtn.Visible = false
        
        local targetPos = lastPosition
        Main.Position = targetPos + UDim2.new(0, 0, 0, -250)
        Main.Size = UDim2.new(0, 10, 0, 10)

        TS:Create(Main, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Position = targetPos,
            Size = UDim2.new(0, 530, 0, 380)
        }):Play()

        task.wait(0.35)
        isToggling = false
    else
        lastPosition = Main.Position
        local centerPos = lastPosition + UDim2.new(0, 265, 0, 190)
        
        local closeTween = TS:Create(Main, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Position = centerPos,
            Size = UDim2.new(0, 0, 0, 0)
        })
        closeTween:Play()
        closeTween.Completed:Wait()

        Main.Visible = false
        Main.Size = UDim2.new(0, 530, 0, 380)
        Main.Position = lastPosition
        OpenBtn.Visible = true
        isToggling = false
    end
end

CloseBtn.MouseButton1Click:Connect(toggleMain)
OpenBtn.MouseButton1Click:Connect(toggleMain)

UIS.InputBegan:Connect(function(i, p) 
    if not p and i.KeyCode == OpenKey then 
        toggleMain() 
    end 
end)

updateUI()
