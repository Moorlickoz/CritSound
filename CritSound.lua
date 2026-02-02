local frame = CreateFrame("Frame")

frame:RegisterEvent("CHAT_MSG_COMBAT_SELF_HITS")     -- melee, автоатаки, большинство способностей (Claw, Rake и т.д.)
frame:RegisterEvent("CHAT_MSG_SPELL_SELF_DAMAGE")    -- чистые spell damage (Fireball, etc.)

-- Пути к звукам (как у тебя)
local SOUND_1 = "Interface\\AddOns\\CritSound\\sound04.ogg"
local SOUND_2 = "Interface\\AddOns\\CritSound\\sound01.ogg"
local SOUND_3 = "Interface\\AddOns\\CritSound\\sound02.ogg"
local SOUND_4 = "Interface\\AddOns\\CritSound\\sound03.ogg"
local SOUND_5 = "Interface\\AddOns\\CritSound\\sound05.ogg"
local SOUND_6 = "Interface\\AddOns\\CritSound\\sound06.ogg"
local SOUND_7 = "Interface\\AddOns\\CritSound\\sound07.ogg"
local SOUND_8 = "Interface\\AddOns\\CritSound\\sound08.ogg"

frame:SetScript("OnEvent", function()
    if event == "CHAT_MSG_COMBAT_SELF_HITS" or event == "CHAT_MSG_SPELL_SELF_DAMAGE" then
        local text = arg1
        
        -- Универсальная проверка критов (RU + EN, БЕЗ lower())
        if text and (
            string.find(text, "crit") or                    -- EN: "You crit...", "crits...", "critically..." (ловит подстроку)
            string.find(text, "критический удар") or       -- RU: автоатаки/melee
            string.find(text, "критический эффект")        -- RU: способности/spells
        ) then
            
            -- Рандом по последней цифре времени (без math/%/массивов)
            local now = GetTime()
            local timeStr = tostring(now)
            local lastDigit = string.sub(timeStr, -1)
            
            if lastDigit == "0" or lastDigit == "8" then
                PlaySoundFile(SOUND_1)
            elseif lastDigit == "1" or lastDigit == "9" then
                PlaySoundFile(SOUND_2)
            elseif lastDigit == "2" then
                PlaySoundFile(SOUND_3)
            elseif lastDigit == "3" then
                PlaySoundFile(SOUND_4)
            elseif lastDigit == "4" then
                PlaySoundFile(SOUND_5)
            elseif lastDigit == "5" then
                PlaySoundFile(SOUND_6)
            elseif lastDigit == "6" then
                PlaySoundFile(SOUND_7)
            elseif lastDigit == "7" then
                PlaySoundFile(SOUND_8)
            end
            
            -- print("КРИТ! Текст: " .. text)
        end
    end
end)