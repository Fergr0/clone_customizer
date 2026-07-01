CloneCustomizer = CloneCustomizer or {}
print("[CloneCustomizer] cl_theme cargado")
function CloneCustomizer.DrawPanel(w,h)

    draw.RoundedBox(
        8,
        0,
        0,
        w,
        h,
        CloneCustomizer.Config.Theme.Panel
    )

end

function CloneCustomizer.DrawBackground(w,h)

    draw.RoundedBox(
        0,
        0,
        0,
        w,
        h,
        CloneCustomizer.Config.Theme.Background
    )

end