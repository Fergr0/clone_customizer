print("[CloneCustomizer] cl_bodygroups cargado")
CloneCustomizer = CloneCustomizer or {}

function CloneCustomizer.CreateBodygroupPanel(parent)

    local scroll = vgui.Create("DScrollPanel", parent)

    scroll:Dock(FILL)
    scroll:DockMargin(10,10,10,10)

    return scroll

end

function CloneCustomizer.LoadBodygroups(modelPanel, panel)

    if not IsValid(modelPanel) then return end
    if not IsValid(panel) then return end

    local ent = modelPanel.Entity
    if not IsValid(ent) then return end

    for _, bg in ipairs(ent:GetBodyGroups()) do

        if bg.num <= 1 then continue end

        ------------------------------------------------
        -- Fila
        ------------------------------------------------

        local row = vgui.Create("DPanel", panel)

        row:Dock(TOP)
        row:DockMargin(0,0,0,8)
        row:SetTall(55)

        row.Paint = function(self,w,h)

            draw.RoundedBox(
                6,
                0,
                0,
                w,
                h,
                CloneCustomizer.UI.Colors.Panel
            )

        end

        ------------------------------------------------
        -- Nombre
        ------------------------------------------------

        local label = vgui.Create("DLabel", row)

        label:Dock(LEFT)
        label:SetWide(240)

        label:SetFont("Clone.Text")
        label:SetText(string.upper(bg.name))
        label:SetTextColor(color_white)
        label:DockMargin(10,0,0,0)

        ------------------------------------------------
        -- Controles
        ------------------------------------------------

        local controls = vgui.Create("DPanel", row)

        controls:Dock(RIGHT)
        controls:SetWide(135)
        controls.Paint = nil

        ------------------------------------------------
        -- Flecha izquierda
        ------------------------------------------------

        local left = CloneCustomizer.UI.CreateButton(controls,"◄")

        left:Dock(LEFT)
        left:SetWide(40)

        ------------------------------------------------
        -- Flecha derecha
        ------------------------------------------------

        local right = CloneCustomizer.UI.CreateButton(controls,"►")

        right:Dock(RIGHT)
        right:SetWide(40)

        ------------------------------------------------
        -- Valor
        ------------------------------------------------

        local value = ent:GetBodygroup(bg.id)

        local valueLabel = vgui.Create("DLabel", controls)

        valueLabel:Dock(FILL)
        valueLabel:SetFont("Clone.Text")
        valueLabel:SetContentAlignment(5)
        valueLabel:SetTextColor(color_white)

        ------------------------------------------------
        -- Actualizar
        ------------------------------------------------

        local function Update()

            ent:SetBodygroup(bg.id, value)

            valueLabel:SetText((value + 1) .. " / " .. bg.num)

        end

        ------------------------------------------------
        -- Atrás
        ------------------------------------------------

        left.DoClick = function()

            surface.PlaySound("buttons/button15.wav")

            value = value - 1

            if value < 0 then
                value = bg.num - 1
            end

            Update()

        end

        ------------------------------------------------
        -- Adelante
        ------------------------------------------------

        right.DoClick = function()

            surface.PlaySound("buttons/button14.wav")

            value = value + 1

            if value >= bg.num then
                value = 0
            end

            Update()

        end

        Update()

    end

end