MEL.DefineRecipe("717_pixelated_lcd", "gmod_subway_81-717_lvz")
RECIPE.Description = "Adds Pixelated LCD Shader for 81-717 LVZ"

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

local LINE_PBL = 2

local function DrawPixelatedScreen(self, panel_name, pos, ang, scale)
    if not Pixelated then return end -- dafuc

    Pixelated.SetBaseTexture(self.PAM)
    Pixelated.SetPixelMask("pixelated/pixelstripes1")
    Pixelated.SetPixelLuma(3)
    Pixelated.SetPixelLayout(Pixelated.LAYOUT_SQUARE, 0)

    Pixelated.Start3D2D(pos, ang, scale)
        Pixelated.DrawWithFunc(function()
            Pixelated.SetDrawColor(255, 255, 255)
            Pixelated.DrawTexturedRect(0,0,1024,512)
        end, false) -- думаю не нужен проход глубины
    Pixelated.End3D2D()

    Pixelated.SetDefaultPixelMask()
end

function RECIPE:Inject(ent, entclass)
    MEL.InjectIntoClientFunction(ent, "Initialize", function(wagon)
        wagon.PixelatedCustomDraw = {}

        wagon.PixelatedCustomDraw["PAMScreen"] = DrawPixelatedScreen
    end, 1)

    MEL.InjectIntoClientFunction(ent, "Think", function(wagon)
        -- print(wagon:GetNW2Bool("PixelatedLCD", false), wagon:GetNW2Int("Type", 0), wagon)
        
        wagon.PixelatedEnableCustom = wagon:GetNW2Bool("PixelatedLCD", false) and (wagon:GetNW2Int("Type", 0) ~= LINE_PBL)
    end)
end
