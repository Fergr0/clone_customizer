print("[CloneCustomizer] cl_menu cargado")
CloneCustomizer = CloneCustomizer or {}

function CloneCustomizer.Open()

    local frame = vgui.Create("DFrame")

    --------------------------------------------------
    -- Configuración
    --------------------------------------------------

    local FRAME_W = 1300
    local FRAME_H = 760

    local HEADER_H = 95
    local MARGIN = 20

    local SIDEBAR_W = 350
    local BOTTOM_H = 70

    frame:SetSize(FRAME_W, FRAME_H)
    frame:Center()
    frame:MakePopup()

    surface.PlaySound("buttons/button9.wav")

    frame:SetTitle("")
    frame:ShowCloseButton(true)
    frame:SetDraggable(true)

    --------------------------------------------------
    -- Fondo
    --------------------------------------------------

    frame.Paint = function(self,w,h)

        draw.RoundedBox(
            8,
            0,
            0,
            w,
            h,
            CloneCustomizer.UI.Colors.Background
        )

        CloneCustomizer.UI.DrawHeader(w, HEADER_H)

        --------------------------------------------------
        -- Izquierda
        --------------------------------------------------

        draw.SimpleText(
            "REPUBLIC ARMORY TERMINAL",
            "Clone.Title",
            25,
            HEADER_H * 0.25,
            Color(240,240,240),
            TEXT_ALIGN_LEFT,
            TEXT_ALIGN_CENTER
        )

        draw.SimpleText(
            "Kamino Equipment Console",
            "Clone.Small",
            27,
            HEADER_H * 0.55,
            Color(130,180,255),
            TEXT_ALIGN_LEFT,
            TEXT_ALIGN_CENTER
        )

        --------------------------------------------------
        -- Derecha
        --------------------------------------------------

        local ply = LocalPlayer()

        draw.SimpleText(
            "● ONLINE",
            "Clone.Small",
            w-25,
            HEADER_H * 0.25,
            Color(0,255,120),
            TEXT_ALIGN_RIGHT,
            TEXT_ALIGN_CENTER
        )

        draw.SimpleText(
            ply:getDarkRPVar("rpname") or ply:Nick(),
            "Clone.Small",
            w-25,
            HEADER_H * 0.50,
            Color(210,210,210),
            TEXT_ALIGN_RIGHT,
            TEXT_ALIGN_CENTER
        )

        draw.SimpleText(
            team.GetName(ply:Team()),
            "Clone.Small",
            w-25,
            HEADER_H * 0.75,
            Color(0,170,255),
            TEXT_ALIGN_RIGHT,
            TEXT_ALIGN_CENTER
        )

        --------------------------------------------------
        -- Línea
        --------------------------------------------------

        surface.SetDrawColor(0,170,255,200)
        surface.DrawRect(20, HEADER_H-2, w-40, 2)

        --------------------------------------------------
        -- Escáner
        --------------------------------------------------

        local scan = (CurTime()*120)%h

        surface.SetDrawColor(0,170,255,10)
        surface.DrawRect(0,scan,w,2)

    end

    --------------------------------------------------
    -- Sidebar
    --------------------------------------------------

    local sidebar = vgui.Create("DPanel",frame)

    frame.Sidebar = sidebar

    sidebar:SetPos(
        MARGIN,
        HEADER_H + MARGIN
    )

    sidebar:SetSize(
        SIDEBAR_W,
        FRAME_H - HEADER_H - BOTTOM_H - MARGIN*3
    )

    sidebar.Paint = function(self,w,h)

        CloneCustomizer.UI.DrawPanel(w,h)

        draw.SimpleText(
            "PERSONALIZACIÓN",
            "Clone.Text",
            15,
            18,
            CloneCustomizer.UI.Colors.Text,
            TEXT_ALIGN_LEFT
        )

    end

    --------------------------------------------------
    -- Opciones
    --------------------------------------------------

    local options = vgui.Create("DScrollPanel",sidebar)

    options:Dock(FILL)
    options:DockMargin(10,45,10,10)

    frame.Options = options

    --------------------------------------------------
    -- Preview
    --------------------------------------------------

    local preview = vgui.Create("DPanel",frame)

    frame.Preview = preview

    preview:SetPos(
        SIDEBAR_W + MARGIN*2,
        HEADER_H + MARGIN
    )

    preview:SetSize(
        FRAME_W - SIDEBAR_W - MARGIN*3,
        FRAME_H - HEADER_H - BOTTOM_H - MARGIN*3
    )

    preview.Paint = function(self,w,h)

        CloneCustomizer.UI.DrawPanel(w,h)

    end

    frame.ModelPanel = CloneCustomizer.CreatePreview(preview)

    timer.Simple(0.05,function()

        if not IsValid(frame) then return end

        frame.Options:Clear()

        CloneCustomizer.LoadSkins(
            frame.ModelPanel,
            frame.SkinPanel
        )

        CloneCustomizer.LoadBodygroups(
            frame.ModelPanel,
            frame.Bodygroups
        )

    end)

    --------------------------------------------------
    -- Bottom
    --------------------------------------------------

    local bottom = vgui.Create("DPanel",frame)

    frame.Bottom = bottom
    frame.Bodygroups = frame.Options
    frame.SkinPanel = frame.Options

    bottom:SetPos(
        MARGIN,
        FRAME_H - BOTTOM_H - MARGIN
    )

    bottom:SetSize(
        FRAME_W - MARGIN*2,
        BOTTOM_H
    )

    bottom.Paint = function(self,w,h)

        CloneCustomizer.UI.DrawPanel(w,h)

    end

    --------------------------------------------------
    -- Aplicar
    --------------------------------------------------

    local apply = CloneCustomizer.UI.CreateButton(bottom,"APLICAR")

    apply:Dock(RIGHT)
    apply:SetWide(220)
    apply:DockMargin(10,10,10,10)

    apply.DoClick = function()

        surface.PlaySound("buttons/button15.wav")

        local ent = frame.ModelPanel.Entity
        if not IsValid(ent) then return end

        net.Start("CloneCustomizer.Apply")

        net.WriteUInt(ent:GetSkin(),8)

        local groups = ent:GetBodyGroups()

        net.WriteUInt(#groups,8)

        for _,bg in ipairs(groups) do

            net.WriteUInt(bg.id,8)
            net.WriteUInt(ent:GetBodygroup(bg.id),8)

        end

        net.SendToServer()

    end

end