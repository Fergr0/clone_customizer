if SERVER then

    AddCSLuaFile("shared/sh_config.lua")

    AddCSLuaFile("client/cl_theme.lua")
    AddCSLuaFile("client/cl_ui.lua")
    AddCSLuaFile("client/cl_fonts.lua")
    AddCSLuaFile("client/cl_preview.lua")
    AddCSLuaFile("client/cl_bodygroups.lua")
    AddCSLuaFile("client/cl_menu.lua")
    AddCSLuaFile("client/cl_desktop.lua")
    AddCSLuaFile("client/cl_skin.lua")

    include("shared/sh_config.lua")

    include("server/sv_network.lua")

else

    include("shared/sh_config.lua")

    include("client/cl_theme.lua")
    include("client/cl_ui.lua")
    include("client/cl_fonts.lua")
    include("client/cl_preview.lua")
    include("client/cl_bodygroups.lua")
    include("client/cl_skin.lua")
    include("client/cl_menu.lua")
    include("client/cl_desktop.lua")

end