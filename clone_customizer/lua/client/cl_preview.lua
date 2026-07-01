print("[CloneCustomizer] cl_preview cargado")
CloneCustomizer = CloneCustomizer or {}

--------------------------------------------------
-- Ajustar cámara automáticamente
--------------------------------------------------

function CloneCustomizer.FitCamera(modelPanel)

    if not IsValid(modelPanel) then return end

    local ent = modelPanel.Entity
    if not IsValid(ent) then return end

    local mn, mx = ent:GetRenderBounds()

    local center = (mn + mx) * 0.5
    local height = mx.z - mn.z

    modelPanel:SetFOV(34)

    modelPanel:SetLookAt(center)

    -- Aleja bastante la cámara para ver el cuerpo entero
    modelPanel.CameraDistance = height * 3.2

    modelPanel:SetCamPos(Vector(
        modelPanel.CameraDistance,
        0,
        center.z
    ))

end

--------------------------------------------------
-- Crear Preview
--------------------------------------------------

function CloneCustomizer.CreatePreview(parent)

    local model = vgui.Create("DModelPanel", parent)

    model:Dock(FILL)

    local ply = LocalPlayer()

    if IsValid(ply) then
        model:SetModel(ply:GetModel())
    else
        model:SetModel("models/player/kleiner.mdl")
    end

    timer.Simple(0, function()

        if not IsValid(model) then return end
        if not IsValid(model.Entity) then return end
        if not IsValid(ply) then return end

        model.Entity:SetSkin(ply:GetSkin())

        for _, bg in ipairs(ply:GetBodyGroups()) do

            model.Entity:SetBodygroup(
                bg.id,
                ply:GetBodygroup(bg.id)
            )

        end

        CloneCustomizer.FitCamera(model)

    end)

    model.Angles = Angle(0,180,0)

    model.LayoutEntity = function(self, ent)

        ent:SetAngles(self.Angles)

    end

    --------------------------------------------------
    -- Rotación con ratón
    --------------------------------------------------

    model.Dragging = false

    model.OnMousePressed = function(self)

        self.Dragging = true
        self.LastMouseX = gui.MouseX()

    end

    model.OnMouseReleased = function(self)

        self.Dragging = false

    end

    model.Think = function(self)

        if not self.Dragging then return end

        local x = gui.MouseX()

        self.Angles.y = (self.Angles.y + ((x - self.LastMouseX) * 0.4)) % 360

        self.LastMouseX = x

    end

    model:SetAmbientLight(Color(255,255,255))
    model:SetDirectionalLight(BOX_TOP, Color(255,255,255))
    model:SetDirectionalLight(BOX_FRONT, Color(220,220,220))

    timer.Simple(0,function()

        if not IsValid(model) then return end

        CloneCustomizer.FitCamera(model)

    end)

    return model

end

--------------------------------------------------
-- Actualizar Preview
--------------------------------------------------

function CloneCustomizer.UpdatePreview(modelPanel)

    if not IsValid(modelPanel) then return end

    timer.Simple(0,function()

        if not IsValid(modelPanel) then return end

        CloneCustomizer.FitCamera(modelPanel)

    end)

end