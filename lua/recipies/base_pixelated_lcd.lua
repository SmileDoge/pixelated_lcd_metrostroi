MEL.DefineRecipe("base_pixelated_lcd", "gmod_subway_base")
RECIPE.Description = "Base for pixelated lcd in trains"

function RECIPE:Inject(ent, entclass)
    MEL.InjectIntoClientFunction(ent, "CreateRT", function(wagon, name, width, height) -- убрать черные полосы на пульте
        local rt = GetRenderTargetEx(
            "Metrostroi"..wagon:EntIndex()..":"..name,
            width or 512,
            height or 512,
            RT_SIZE_NO_CHANGE,
            MATERIAL_RT_DEPTH_SHARED,
            14, -- CLAMPS, CLAMPT, TEXTUREFLAGS_TRILINEAR
            CREATERENDERTARGETFLAGS_UNFILTERABLE_OK,
            IMAGE_FORMAT_BGRA8888
        )

        if not rt then error("Cant create RT\n") end

        return MEL.Return, rt
    end)

    MEL.InjectIntoClientFunction(ent, "DrawOnPanel", function(wagon, panel_name, func, override)
        if not override and not wagon:ShouldDrawPanel(panel_name) then return end

        local panel = wagon.ButtonMapMatrix and wagon.ButtonMapMatrix[panel_name] or wagon.ButtonMap[panel_name]

        if Pixelated and wagon.PixelatedEnableCustom and wagon.PixelatedCustomDraw and wagon.PixelatedCustomDraw[panel_name] then
            wagon.PixelatedCustomDraw[panel_name](wagon, panel_name, wagon:LocalToWorld(panel.pos),wagon:LocalToWorldAngles(panel.ang),panel.scale)
        else
            cam.Start3D2D(wagon:LocalToWorld(panel.pos),wagon:LocalToWorldAngles(panel.ang),panel.scale)
                func(panel)
            cam.End3D2D()
        end

        return MEL.Return
    end)
end