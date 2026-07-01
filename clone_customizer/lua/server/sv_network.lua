print("[CloneCustomizer] sv_network cargado")

util.AddNetworkString("CloneCustomizer.Apply")

net.Receive("CloneCustomizer.Apply", function(len, ply)

    --------------------------------------------------
    -- Skin
    --------------------------------------------------

    local skin = net.ReadUInt(8)

    --------------------------------------------------
    -- Bodygroups
    --------------------------------------------------

    local amount = net.ReadUInt(8)

    local bodygroups = {}

    for i = 1, amount do

        local id = net.ReadUInt(8)
        local value = net.ReadUInt(8)

        bodygroups[id] = value

    end

    --------------------------------------------------
    -- Aplicar apariencia
    --------------------------------------------------

    timer.Simple(0, function()

        if not IsValid(ply) then return end

        ply:SetSkin(skin)

        print("[CloneCustomizer] Aplicando apariencia:")

        print("Skin -> "..skin)

        for id, value in pairs(bodygroups) do

            print("Bodygroup "..id.." -> "..value)

            ply:SetBodygroup(id, value)

        end

    end)

end)