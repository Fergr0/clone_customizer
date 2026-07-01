list.Set("DesktopWindows", "CloneArmory", {

    title = "Clone Armory",

    icon = "icon16/user.png",

    width = 960,

    height = 700,

    onewindow = true,

    init = function(icon, window)

        CloneCustomizer.Open()

        window:Close()

    end

})