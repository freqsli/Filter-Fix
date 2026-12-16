local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
f:SetScript("OnEvent", function()
    if C_PetJournal then
        if C_PetJournal.ClearSearchFilter then
            C_PetJournal.ClearSearchFilter()
        end
        if C_PetJournal.SetDefaultFilters then
            C_PetJournal.SetDefaultFilters()
        end
        if C_PetJournal.GetNumPetTypes and C_PetJournal.SetPetTypeFilter then
            for i = 1, C_PetJournal.GetNumPetTypes() do
                C_PetJournal.SetPetTypeFilter(i, true)
            end
        end
    end
end)