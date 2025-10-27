MEL.DefineRecipe("722_pixelated_lcd", {"gmod_subway_81-722"})
RECIPE.Description = "Adds Pixelated LCD Shader for 81-722"

function RECIPE:InjectSpawner(entclass)
    MEL.AddSpawnerField(entclass, {
        Name = "PixelatedLCD",
        Translation = "Pixelated LCD",
        Type = "Boolean",
        Section = "Cabine",
        Default = true,
    })

    -- MEL.AddSpawnerField(entclass, {
    --     [1] = "PixelatedLCD",
    --     [2] = "Pixelated LCD",
    --     [3] = "Boolean",
    --     [4] = true,
    -- })
end

local function DrawPixelatedScreenVityazSarmat(self, panel_name, pos, ang, scale)
    if not Pixelated then return end -- dafuc

    Pixelated.SetBaseTexture(self[panel_name])
    Pixelated.SetPixelMask("pixelated/pixelstripes1")
    Pixelated.SetPixelLuma(3)
    Pixelated.SetPixelLayout(Pixelated.LAYOUT_SQUARE, 0)

    Pixelated.Start3D2D(pos, ang, scale)
        Pixelated.DrawWithFunc(function()
            Pixelated.SetDrawColor(255, 255, 255)
            Pixelated.DrawTexturedRect(0,0,1024,1024)
        end, false) -- думаю не нужен проход глубины
    Pixelated.End3D2D()

    Pixelated.SetDefaultPixelMask()
end

function RECIPE:Inject(ent, entclass)
    MEL.InjectIntoClientFunction(ent, "Initialize", function(wagon)
        wagon.PixelatedCustomDraw = {}

        wagon.PixelatedCustomDraw["Vityaz"] = DrawPixelatedScreenVityazSarmat
        wagon.PixelatedCustomDraw["Sarmat"] = DrawPixelatedScreenVityazSarmat
    end, 1)

    MEL.InjectIntoClientFunction(ent, "Think", function(wagon)
        wagon.PixelatedEnableCustom = wagon:GetNW2Bool("PixelatedLCD", false)
    end)
end
