local function injectBase()
    if SERVER then return end

    local ENT = scripted_ents.GetStored("gmod_subway_base").t

    pix_oldCreateRT = pix_oldCreateRT or ENT.CreateRT

    ENT.CreateRT = function(self, name, width, height)
        local rt = GetRenderTargetEx(
            "Metrostroi"..self:EntIndex()..":"..name,
            width or 512,
            height or 512,
            RT_SIZE_NO_CHANGE,
            MATERIAL_RT_DEPTH_SHARED,
            14, -- CLAMPS, CLAMPT, TEXTUREFLAGS_TRILINEAR
            CREATERENDERTARGETFLAGS_UNFILTERABLE_OK,
            IMAGE_FORMAT_BGRA8888
        )

        if not rt then error("Cant create RT\n") end

        return rt
    end

    pix_oldDrawOnPanel = pix_oldDrawOnPanel or ENT.DrawOnPanel

    ENT.DrawOnPanel = function(self, panel_name, func, override)
        if not override and not self:ShouldDrawPanel(panel_name) then return end

        local panel = self.ButtonMapMatrix and self.ButtonMapMatrix[panel_name] or self.ButtonMap[panel_name]

        if Pixelated and self.PixelatedEnableCustom and self.PixelatedCustomDraw and self.PixelatedCustomDraw[panel_name] then
            self.PixelatedCustomDraw[panel_name](self, panel_name, self:LocalToWorld(panel.pos),self:LocalToWorldAngles(panel.ang),panel.scale)
        else
            cam.Start3D2D(self:LocalToWorld(panel.pos),self:LocalToWorldAngles(panel.ang),panel.scale)
                func(panel)
            cam.End3D2D()
        end
    end
end

local function injectSpawner(ENT)
    table.insert(ENT.Spawner, {"PixelatedLCD", "Pixelated LCD", "Boolean", true})
end

--[[=============== 81-717 LVZ ====================]]

local LINE_PBL = 2

local function DrawPixelatedScreenLVZ(self, panel_name, pos, ang, scale)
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

local function inject717()
    local ENT = scripted_ents.GetStored("gmod_subway_81-717_lvz").t

    injectSpawner(ENT)
    
    if SERVER then return end

    pix_old717LVZInitialize = pix_old717LVZInitialize or ENT.Initialize

    ENT.Initialize = function(self)
        local ret = pix_old717LVZInitialize(self)

        self.PixelatedCustomDraw = {}
        self.PixelatedCustomDraw["PAMScreen"] = DrawPixelatedScreenLVZ

        return ret
    end

    pix_old717LVZThink = pix_old717LVZThink or ENT.Think

    ENT.Think = function(self, ...)
        self.PixelatedEnableCustom = self:GetNW2Bool("PixelatedLCD", false) and (self:GetNW2Int("Type", 0) ~= LINE_PBL)

        return pix_old717LVZThink(self, ...)
    end
end

--[[END =============== 81-717 LVZ ==================== END]]


--[[=============== 81-722 ====================]]

local function DrawPixelatedScreenVityazSarmat722(self, panel_name, pos, ang, scale)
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

local function inject722()
    local ENT = scripted_ents.GetStored("gmod_subway_81-722").t
    
    injectSpawner(ENT)
    
    if SERVER then return end

    pix_old722Initialize = pix_old722Initialize or ENT.Initialize

    ENT.Initialize = function(self)
        local ret = pix_old722Initialize(self)

        self.PixelatedCustomDraw = {}

        self.PixelatedCustomDraw["Vityaz"] = DrawPixelatedScreenVityazSarmat722
        self.PixelatedCustomDraw["Sarmat"] = DrawPixelatedScreenVityazSarmat722

        return ret
    end

    pix_old722Think = pix_old722Think or ENT.Think

    ENT.Think = function(self, ...)
        self.PixelatedEnableCustom = self:GetNW2Bool("PixelatedLCD", false)

        return pix_old722Think(self, ...)
    end
end

--[[END =============== 81-722 ==================== END]]

--[[=============== 81-760 ====================]]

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

local function inject760()
    local ENT = scripted_ents.GetStored("gmod_subway_81-760").t
    
    injectSpawner(ENT)

    if SERVER then return end

    pix_old760Initialize = pix_old760Initialize or ENT.Initialize

    ENT.Initialize = function(self)
        local ret = pix_old760Initialize(self)

        self.PixelatedCustomDraw = {}

        self.PixelatedCustomDraw["Vityaz"] = DrawPixelatedScreenVityaz
        self.PixelatedCustomDraw["Speedometer"] = DrawPixelatedScreenSpedoCIS
        self.PixelatedCustomDraw["BMCIS"] = DrawPixelatedScreenSpedoCIS
        self.PixelatedCustomDraw["CAMS"] = DrawPixelatedScreenCAMS

        return ret
    end

    pix_old760Think = pix_old760Think or ENT.Think

    ENT.Think = function(self, ...)
        self.PixelatedEnableCustom = self:GetNW2Bool("PixelatedLCD", false)

        return pix_old760Think(self, ...)
    end
end

local function inject760A()
    local ENT = scripted_ents.GetStored("gmod_subway_81-760a").t

    injectSpawner(ENT)

    if SERVER then return end

    pix_old760AInitialize = pix_old760AInitialize or ENT.Initialize

    ENT.Initialize = function(self)
        local ret = pix_old760AInitialize(self)

        self.PixelatedCustomDraw = {}

        self.PixelatedCustomDraw["Vityaz"] = DrawPixelatedScreenVityaz
        self.PixelatedCustomDraw["Speedometer"] = DrawPixelatedScreenSpedoCIS
        self.PixelatedCustomDraw["BMCIS"] = DrawPixelatedScreenSpedoCIS
        self.PixelatedCustomDraw["CAMS"] = DrawPixelatedScreenCAMS

        return ret
    end

    pix_old760AThink = pix_old760AThink or ENT.Think

    ENT.Think = function(self, ...)
        self.PixelatedEnableCustom = self:GetNW2Bool("PixelatedLCD", false)

        return pix_old760AThink(self, ...)
    end
end

timer.Simple(1, function()
    injectBase()
    inject717()
    inject722()
    inject760()
    inject760A()
end)