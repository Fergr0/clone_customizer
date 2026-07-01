print("[CloneCustomizer] cl_skin cargado")
CloneCustomizer = CloneCustomizer or {}

function CloneCustomizer.CreateSkinPanel(parent)

    local panel = vgui.Create("DPanel", parent)

    panel:Dock(TOP)
    panel:SetTall(42)
    panel:DockMargin(0, 0, 0, 6)

    panel.Paint = nil

    return panel

end

function CloneCustomizer.LoadSkins(modelPanel, panel)

    local ent = modelPanel.Entity

    if not IsValid(ent) then return end

    local skinCount = ent:SkinCount()

    if skinCount <= 1 then
        return
    end

    local value = ent:GetSkin()

    local row = vgui.Create("DPanel", panel)
    row:Dock(TOP)
    row:SetTall(38)

    row.Paint = nil

    local name = vgui.Create("DLabel", row)
    name:Dock(LEFT)
    name:SetWide(100)
    name:SetText("Skin")
    name:SetFont("Clone.Text")

    local left = vgui.Create("DButton", row)
    left:Dock(LEFT)
    left:SetWide(30)
    left:SetText("<")

    local valueLabel = vgui.Create("DLabel", row)
    valueLabel:Dock(LEFT)
    valueLabel:SetWide(40)
    valueLabel:SetContentAlignment(5)
    valueLabel:SetFont("Clone.Text")

    local right = vgui.Create("DButton", row)
    right:Dock(LEFT)
    right:SetWide(30)
    right:SetText(">")

    local function Update()

        valueLabel:SetText(tostring(value))

        ent:SetSkin(value)

    end

    left.DoClick = function()

        value = math.max(0, value - 1)

        Update()

    end

    right.DoClick = function()

        value = math.min(skinCount - 1, value + 1)

        Update()

    end

    Update()

end