print("[CloneCustomizer] cl_ui cargado")
CloneCustomizer = CloneCustomizer or {}
CloneCustomizer.UI = CloneCustomizer.UI or {}

-- Colores

CloneCustomizer.UI.Colors = {

    Background = Color(18,20,28),

    Header = Color(26,30,42),

    Panel = Color(31,35,49),

    Accent = Color(0,140,255),

    Border = Color(50,55,70),

    Text = Color(245,245,245),

    TextDark = Color(180,180,180)

}

----------------------------------------------------
-- Panel
----------------------------------------------------

function CloneCustomizer.UI.DrawPanel(w,h)

    draw.RoundedBox(
        8,
        0,
        0,
        w,
        h,
        CloneCustomizer.UI.Colors.Panel
    )

    -- Borde
    surface.SetDrawColor(0,170,255,120)
    surface.DrawOutlinedRect(0,0,w,h,1)

    -- Línea superior brillante
    surface.SetDrawColor(0,200,255,180)
    surface.DrawRect(0,0,w,2)

end

----------------------------------------------------
-- Header
----------------------------------------------------

function CloneCustomizer.UI.DrawHeader(w,h)

    draw.RoundedBoxEx(
        8,
        0,
        0,
        w,
        h,
        CloneCustomizer.UI.Colors.Header,
        true,
        true,
        false,
        false
    )

    surface.SetDrawColor(0,170,255,200)
    surface.DrawRect(0,h-2,w,2)

end

--------------------------------------------------
-- Button
--------------------------------------------------

function CloneCustomizer.UI.CreateButton(parent, text)

    local button = vgui.Create("DButton", parent)

    button:SetText("")
    button:SetTall(42)

    button.Lerp = 0
    button.Selected = false

    button.Paint = function(self, w, h)

        self.Lerp = Lerp(FrameTime() * 10, self.Lerp, self:IsHovered() and 1 or 0)

    local target = self.Selected and 1 or self.Lerp

    local bg = Color(
        Lerp(target, 40, 55),
        Lerp(target, 45, 120),
        Lerp(target, 60, 255)
    )

        draw.RoundedBox(6, 0, 0, w, h, bg)
        -- Glow superior
        surface.SetDrawColor(0,200,255,80)
        surface.DrawRect(2,2,w-4,2)

        -- Borde
        surface.SetDrawColor(0,170,255,150)
        surface.DrawOutlinedRect(0,0,w,h,1)

        draw.SimpleText(
            text,
            "Clone.Text",
            w / 2,
            h / 2,
            color_white,
            TEXT_ALIGN_CENTER,
            TEXT_ALIGN_CENTER
        )

    end

    return button

end

--------------------------------------------------
-- List
--------------------------------------------------

function CloneCustomizer.UI.CreateList(parent)

    local scroll = vgui.Create("DScrollPanel", parent)

    scroll:Dock(FILL)
    scroll:DockMargin(10,10,10,10)

    local list = {}

    list.Panel = scroll
    list.Items = {}

    function list:AddItem(text, callback)

        local button = CloneCustomizer.UI.CreateButton(scroll, text)

        button:Dock(TOP)
        button:DockMargin(0,0,0,6)

    button.DoClick = function()

        for _, item in ipairs(self.Items) do
            item.Selected = false
        end

        button.Selected = true

        if callback then
            callback(button)
        end

    end

        table.insert(self.Items, button)

        return button

    end

    return list

end