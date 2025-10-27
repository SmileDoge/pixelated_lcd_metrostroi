MEL.DefineRecipe("760_pixelated_lcd", {"gmod_subway_81-760", "gmod_subway_81-760a"})
RECIPE.Description = "Adds Pixelated LCD Shader for 81-760, 81-760A"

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

local function metrostroiDrawRect(x, y, w, h)
    Pixelated.DrawTexturedRect(x - w / 2, y - h / 2, w, h)
end

local function DrawPixelatedScreenVityaz(self, panel_name, pos, ang, scale)
    if not Pixelated then return end

    Pixelated.SetBaseTexture(self.Vityaz)
    Pixelated.SetPixelMask("pixelated/pixelstripes1")
    Pixelated.SetPixelLuma(3)
    Pixelated.SetPixelLayout(Pixelated.LAYOUT_SQUARE, 0)

    Pixelated.Start3D2D(pos, ang, scale)
        Pixelated.DrawWithFunc(function()
            Pixelated.SetDrawColor(255, 255, 255)
            metrostroiDrawRect(518-18,520-80,1024-20,1024-160)
        end, false)
    Pixelated.End3D2D()

    Pixelated.SetDefaultPixelMask()
end

local function DrawPixelatedScreenSpedoCIS(self, panel_name, pos, ang, scale)
    if not Pixelated then return end

    Pixelated.SetBaseTexture(self[panel_name])
    Pixelated.SetPixelMask("pixelated/pixelstripes1")
    Pixelated.SetPixelLuma(3)
    Pixelated.SetPixelLayout(Pixelated.LAYOUT_SQUARE, 0)

    Pixelated.Start3D2D(pos, ang, scale)
        Pixelated.DrawWithFunc(function()
            Pixelated.SetDrawColor(255, 255, 255)
            metrostroiDrawRect(512, 512, 1024, 1024)
        end, false)
    Pixelated.End3D2D()

    Pixelated.SetDefaultPixelMask()
end

local function DrawPixelatedScreenCAMS(self, panel_name, pos, ang, scale)
    if not Pixelated then return end

    Pixelated.SetBaseTexture(self.CAMS)
    Pixelated.SetPixelMask("pixelated/pixelstripes1")
    Pixelated.SetPixelLuma(3)
    Pixelated.SetPixelLayout(Pixelated.LAYOUT_SQUARE, 0)

    Pixelated.Start3D2D(pos, ang, scale)
        Pixelated.DrawWithFunc(function()
            Pixelated.SetDrawColor(255, 255, 255)
            metrostroiDrawRect(529,446,1024,768)
        end, false)
    Pixelated.End3D2D()

    Pixelated.SetDefaultPixelMask()
end

function RECIPE:Inject(ent, entclass)
    MEL.InjectIntoClientFunction(ent, "Initialize", function(wagon)
        wagon.PixelatedCustomDraw = {}

        wagon.PixelatedCustomDraw["Vityaz"] = DrawPixelatedScreenVityaz
        wagon.PixelatedCustomDraw["Speedometer"] = DrawPixelatedScreenSpedoCIS
        wagon.PixelatedCustomDraw["BMCIS"] = DrawPixelatedScreenSpedoCIS
        wagon.PixelatedCustomDraw["CAMS"] = DrawPixelatedScreenCAMS
    end, 1)

    MEL.InjectIntoClientFunction(ent, "Think", function(wagon)
        wagon.PixelatedEnableCustom = wagon:GetNW2Bool("PixelatedLCD", false)
    end)
end
