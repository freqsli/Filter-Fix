local running = false

local function ResetPets()
    if running or InCombatLockdown() then return end
    local p = C_PetJournal
    if not p or not (PetJournal and PetJournal:IsShown()) then return end

    running = true
    local isDefault = p.IsUsingDefaultFilters and p.IsUsingDefaultFilters()
    local collected = p.IsFilterChecked and p.IsFilterChecked(LE_PET_JOURNAL_FILTER_COLLECTED)
    local notCollected = p.IsFilterChecked and p.IsFilterChecked(LE_PET_JOURNAL_FILTER_NOT_COLLECTED)

    if not (isDefault and collected and not notCollected) then
        if not isDefault and p.SetDefaultFilters then p.SetDefaultFilters() end
        if p.ClearSearchFilter and p.GetSearchFilter and p.GetSearchFilter() ~= "" then p.ClearSearchFilter() end

        if p.SetPetTypeFilter and p.GetNumPetTypes and p.IsPetTypeChecked then
            local n = p.GetNumPetTypes()
            for i = 1, n do
                if not p.IsPetTypeChecked(i) then p.SetPetTypeFilter(i, true) end
            end
        end
        if p.SetPetSourceChecked and p.GetNumPetSources and p.IsPetSourceChecked then
            local n = p.GetNumPetSources()
            for i = 1, n do
                if not p.IsPetSourceChecked(i) then p.SetPetSourceChecked(i, true) end
            end
        end
        if p.SetFilterChecked then
            if not collected then p.SetFilterChecked(LE_PET_JOURNAL_FILTER_COLLECTED, true) end
            if notCollected then p.SetFilterChecked(LE_PET_JOURNAL_FILTER_NOT_COLLECTED, false) end
        end
    end
    running = false
end

local function ResetToys()
    if running or InCombatLockdown() then return end
    local t = C_ToyBox
    if not t or not (ToyBox and ToyBox:IsShown()) then return end

    running = true
    local s = C_ToyBoxInfo or t
    if s.ClearSearchFilter and s.GetSearchFilter and s.GetSearchFilter() ~= "" then s.ClearSearchFilter() end
    if t.SetCollectedShown and t.GetCollectedShown and not t.GetCollectedShown() then t.SetCollectedShown(true) end
    if t.SetUncollectedShown and t.GetUncollectedShown and t.GetUncollectedShown() then t.SetUncollectedShown(false) end

    if t.SetAllSourcesChecked then
        t.SetAllSourcesChecked(true)
    elseif C_ToyBoxInfo and C_ToyBoxInfo.SetAllSourcesChecked then
        C_ToyBoxInfo.SetAllSourcesChecked(true)
    elseif C_PetJournal and C_PetJournal.GetNumPetSources and C_PetJournal.IsPetSourceChecked and t.SetSourceTypeFilter then
        local n = C_PetJournal.GetNumPetSources()
        for i = 1, n do
            if not C_PetJournal.IsPetSourceChecked(i) then t.SetSourceTypeFilter(i, true) end
        end
    end
    running = false
end

local f = CreateFrame("Frame")
f:RegisterEvent("ADDON_LOADED")
f:SetScript("OnEvent", function(self, _, name)
    if name ~= "Blizzard_Collections" then return end
    self:UnregisterEvent("ADDON_LOADED")
    if PetJournal then
        PetJournal:HookScript("OnShow", function() C_Timer.After(0.02, ResetPets) end)
    end
    if ToyBox then
        ToyBox:HookScript("OnShow", function() C_Timer.After(0.02, ResetToys) end)
    end
end)
