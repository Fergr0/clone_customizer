concommand.Add("clone_menu", function()

    if not CloneCustomizer or not CloneCustomizer.Open then
        print("[CloneCustomizer] ERROR: El menú no está cargado.")
        return
    end

    CloneCustomizer.Open()

end)