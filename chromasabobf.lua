-- unwalk
-- made by chroma.. and claude ai.. thanx

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- state
local unwalkEnabled = false
local animateScript = nil
local animator = nil
local originalAnimateParent = nil
local originalAnimatorParent = nil

local function v0() local v3=player.Character;if  not v3 then print("character not found");return;end print("enabling unwalk");wait(0.3 -0 );animateScript=v3:FindFirstChild("Animate");if animateScript then local v7=117 -(32 + 85) ;local v8;while true do if (v7==(2 + 0)) then for v14=1 + 0 , #v8 do print("  - "   .. v8[v14].Name   .. " ("   .. v8[v14].ClassName   .. ")" );end animateScript.Parent=game;v7=3;end if (v7==(958 -(892 + 65))) then v8=animateScript:GetChildren();print("animate script has "   ..  #v8   .. " children" );v7=4 -2 ;end if (v7==(5 -2)) then print("moved entire animate script to game");break;end if (v7==(0 -0)) then print("found animate script");originalAnimateParent=animateScript.Parent;v7=351 -(87 + 263) ;end end else warn("animate script not found");end local v4=v3:FindFirstChild("Humanoid");if v4 then local v9=180 -(67 + 113) ;while true do if (v9==0) then animator=v4:FindFirstChildOfClass("Animator");if animator then local v15=0 + 0 ;while true do if (v15==(2 -1)) then animator.Parent=game;print("moved animator to game");break;end if (v15==0) then print("found animator");originalAnimatorParent=animator.Parent;v15=1;end end else print("no animator found");end break;end end end print("unwalk enabled - animations should be stopped");end local function v1() local v5=0 + 0 ;while true do if ((7 -5)==v5) then animator=nil;originalAnimateParent=nil;v5=3;end if (v5==(953 -(802 + 150))) then if (animator and originalAnimatorParent) then animator.Parent=originalAnimatorParent;print("restored animator");end animateScript=nil;v5=5 -3 ;end if (v5==3) then originalAnimatorParent=nil;print("unwalk disabled - animations restored");break;end if (v5==(0 -0)) then print("disabling unwalk");if (animateScript and originalAnimateParent) then animateScript.Parent=originalAnimateParent;print("restored animate script");end v5=1 + 0 ;end end end local function v2(v6) unwalkEnabled=v6;if unwalkEnabled then v0();else v1();end end

-- create another thingy maggigy yah
local toggleUnwalk = v2

-- ui library
local ui = {}
do
    ui.__index = ui

    local plrs = game.Players
    local plr = plrs.LocalPlayer
    local mouse = plr:GetMouse()

    local rgb = Color3.fromRGB
    local v2 = Vector2.new

    local frappe = {
        crust = rgb(35, 38, 52),
        mantle = rgb(41, 44, 60),
        base = rgb(48, 52, 70),
        surface0 = rgb(65, 69, 89),
        surface1 = rgb(81, 87, 109),
        surface2 = rgb(98, 104, 128),
        overlay0 = rgb(115, 121, 148),
        overlay1 = rgb(131, 138, 167),
        overlay2 = rgb(148, 156, 187),
        subtext0 = rgb(165, 173, 206),
        subtext1 = rgb(198, 208, 245),
        text = rgb(202, 211, 245),
        rosewater = rgb(242, 213, 207),
        flamingo = rgb(238, 190, 190),
        pink = rgb(244, 184, 228),
        mauve = rgb(202, 158, 230),
        red = rgb(231, 130, 132),
        maroon = rgb(234, 153, 156),
        peach = rgb(239, 159, 118),
        yellow = rgb(229, 200, 144),
        green = rgb(166, 209, 137),
        teal = rgb(129, 200, 190),
        sky = rgb(153, 209, 219),
        sapphire = rgb(133, 193, 220),
        blue = rgb(140, 170, 238),
        lavender = rgb(186, 187, 241),
        overlay = rgb(115, 121, 148),
    }

    local function mp()
        return v2(mouse.X, mouse.Y)
    end

    local function mousebound(pos,size)
        local m = mp()
        return m.x >= pos.x and m.x <= (pos.x + size.x) and m.y >= pos.y and m.y <= (pos.y + size.y)
    end

    local function change(inst, tab)
        if typeof(inst) == "table" and #inst > 1 then
            for i_, v_ in inst do
                for i, v in tab do
                    v_[i] = v
                end
            end
        else
            for i, v in tab do
                inst[i] = v
            end
        end
    end

    local function create(drawing, properties)
        local d = Drawing.new(drawing)
        change(d, properties)
        return d
    end

    local function lerp(a, b, t)
        return a + (b - a) * t
    end

    local function getLerp(lerp_val,delta)
        return 1 - (0.5 ^ (delta * lerp_val * 60))
    end

    local function lerpRGB(c1, c2, t)
        local success,result = pcall(function()
            return rgb(
                math.floor(lerp(c1.R * 255, c2.R * 255, t)),
                math.floor(lerp(c1.G * 255, c2.G * 255, t)),
                math.floor(lerp(c1.B * 255, c2.B * 255, t))
            )
        end)
        if success then return result end
        if not success then return c1 end
    end

    local function textbound(str)
        return #str * 7, 7
    end

    local function centertext(str, position, size)
        local x,y = textbound(str)
        return v2(
            position.X + (size.X - x) / 2,
            position.Y + (size.Y - y*1.5) / 2
        )
    end

    local function createGradient(frameRect, colorStart, colorEnd, breaks)
        local colorStart = colorStart
        local colorEnd = colorEnd
        local bands = {}

        if not frameRect.Position then frameRect.Position = v2() end
        if not frameRect.Size then frameRect.Size = v2() end

        local breakHeight = frameRect.Size.Y / breaks

        for i = 0, breaks - 1 do
            local t = i / (breaks - 1)
            local color = lerpRGB(colorStart, colorEnd, t)

            local rect = Drawing.new("Square")
            rect.Filled = true
            rect.Color = color
            rect.Size = Vector2.new(frameRect.Size.X, breakHeight + 1)
            rect.Position = Vector2.new(frameRect.Position.X, frameRect.Position.Y + (i * breakHeight))
            table.insert(bands, rect)
        end

        return setmetatable({
            Remove = function()
                for i,v in bands do v:Remove() end
            end,
            ChangeColor = function(cs,ce)
                colorStart = cs
                colorEnd = ce

                for i,v in bands do
                    local t = i / (breaks - 1)
                    local color = lerpRGB(colorStart, colorEnd, t)
                    v.Color = color
                end
            end
        },{
            __index = function(_self,index)
                if index == "Size" then return frameRect.Size end
                return bands[1][index]
            end,
            __newindex = function(_self,index,val)
                for i,v in bands do
                    if index == "Size" then
                        frameRect.Size = val
                        breakHeight = frameRect.Size.Y / breaks
                        v.Size = v2(val.X, breakHeight+1)
                        v.Position = v2(frameRect.Position.X, frameRect.Position.Y + (i * breakHeight))
                    elseif index == "Position" then
                        frameRect.Position = val
                        v.Position = v2(frameRect.Position.X, frameRect.Position.Y + (i * breakHeight))
                    elseif index ~= "Color" then
                        v[index] = val
                    end
                end
            end
        })
    end

    local function createOutline(v, color, zindex)
        local out = Drawing.new("Square")
        change(out, {
            Position = v.Position + Vector2.new(1, 1),
            Size = v.Size + Vector2.new(-2,-2),
            Filled = true,
            Color = color or rgb(148, 156, 187),
            ZIndex = zindex or -1
        })
        return out
    end

    function ui:create(title,settings)
        local self = setmetatable({}, ui)
        local settings = settings or {}

        self.keys = {
            delete = { mem = 0x2E },
            minus = { mem = 0xBD },
            mouse1 = { mem = 0x01 },
            mouse2 = { mem = 0x02 },
            leftshift = { mem = 0xA0 },
        }

        for i, v in self.keys do
            v.click = false
            v.hold = false
        end

        self.w = 500
        self.h = 400

        if settings.size then
            self.w = settings.size.X
            self.h = settings.size.Y
        end

        local middle = (workspace.CurrentCamera.ViewportSize*.5) - (v2(self.w,self.h)*.5)
        self.x = middle.X
        self.y = middle.Y

        self.name = title or "UI"
        self.padding = 3
        self.th = 25
        self.taboffset = 45

        self.tabs = {}
        self.currenttab = 1

        self.closebind = "minus"

        self.transparency = 0
        self.open = true
        self.running = true

        self.border = 4

        self.colors = frappe

        self._last = 0
        self._draggable = false
        self._interacting = false

        local main = create("Square", {Filled = true, Color = self.colors.base})
        local main_outline = createOutline(main,self.colors.crust,-1)

        local mantle = create("Square",{Filled = true, Color = self.colors.mantle})
        local text = create("Text", {Text = self.name, Color = self.colors.text,ZIndex = 3, Outline = false})
        local gradient = createGradient({Position = v2(self.x,self.y), Size = v2(self.w,self.th)}, self.colors.base,self.colors.surface0,25)
        local gradient_outline = create("Line",{ZIndex = 1,Thickness = 2})

        gradient.ZIndex = 2

        self._dcache = {main,main_outline,mantle,text,gradient,gradient_outline}

        return self
    end

    function ui:step()
        local delta = 0.016
        self._last = self._last + delta

        local m = mp()

        -- only block roblox input when actively interacting with ui
        local isHoveringUI = false
        if self.open then
            local _main = self._dcache[1]
            isHoveringUI = mousebound(_main.Position, v2(self.w, self.h))
        end
        
        -- block input only when hovering over ui or dragging
        self._interacting = isHoveringUI or self._dragging
        setrobloxinput(not self._interacting)

        for i, v in self.keys do
            local keydown = iskeypressed(v.mem)
            if keydown then
                if not v.hold and not v.click then
                    v.click = true
                else
                    v.click = false
                end
                v.hold = true
            else
                v.hold = false
            end
        end

        if self.keys[self.closebind].click then self.open = not self.open end

        if not self.open then 
            self.keys.mouse1.click = false 
            self.keys.mouse1.hold = false 
        end

        local function fetchtrans(transparency)
            return lerp(transparency,self.transparency,getLerp(.35,delta))
        end

        local _drawings = self._dcache
        local _colors = self.colors

        local _main = _drawings[1]
        local _mainoutline = _drawings[2]
        local _mantle = _drawings[3]
        local _text = _drawings[4]
        local _gradient = _drawings[5]
        local _gradientout = _drawings[6]

        change(_main,{
            Position = v2(self.x,self.y),
            Size = v2(self.w,self.h)
        })

        change(_mainoutline,{
            Position = v2(self.x,self.y)-(v2(.5,.5)*self.border),
            Size = v2(self.w+self.border,self.h+self.border)
        })

        change(_text,{
            Position = v2(self.x+5, self.y+self.th/2-5)
        })

        change(_mantle,{
            Position = v2(self.x+self.padding/2, self.y+(self.th+self.taboffset)+self.padding/2),
            Size = v2(self.w-self.padding,self.h-(self.th+self.taboffset)-self.padding)
        })

        change(_gradient,{Position = v2(self.x,self.y), Size = v2(self.w,self.th)})
        change(_gradientout,{
            From = v2(self.x,self.y+self.th+_gradientout.Thickness),
            To = v2(self.x+self.w,self.y+self.th+_gradientout.Thickness),
            Color = _colors.crust
        })

        for i,v in _drawings do
            v.Transparency = fetchtrans(v.Transparency)
        end

        self.transparency = self.open and (self.customtransparency or 1) or 0

        if mousebound(_main.Position,v2(self.w,self.th)) and self.open then
            if self.keys.mouse1.click then
                self._dragging = true
                self._dragoffset = m - v2(self.x,self.y)
            end
        end

        if self._dragging then
            if self.keys.mouse1.hold then
                self.x = m.x - self._dragoffset.x
                self.y = m.y - self._dragoffset.y
            else
                self._dragging = false
            end

            self.keys.mouse1.click = false
        end

        local tabWidth = (self.w - (self.padding * (#self.tabs + 1))) / math.max(#self.tabs, 1)
        local tabHeight = self.taboffset - self.padding

        for i, tab in self.tabs do
            local tabX = self.x+self.padding+(i - 1)*(tabWidth + self.padding)
            local tabY = self.y+self.th+self.padding+1

            change(tab.button, {
                Position = v2(tabX, tabY),
                Size = v2(tabWidth, tabHeight-self.padding*2),
                Transparency = fetchtrans(tab.button.Transparency),
                ZIndex = 2
            })

            change(tab.buttonoutline, {
                Position = tab.button.Position - v2(1, 1),
                Size = tab.button.Size + v2(2,3),
                Transparency = fetchtrans(tab.button.Transparency),
                Color = _colors.crust
            })

            if mousebound(tab.button.Position,tab.button.Size) and self.keys.mouse1.click then
                self.currenttab = i
            end

            change(tab.text, {
                Position = v2(tabX + 5, tabY + (tabHeight / 2) - 6),
                Transparency = fetchtrans(tab.text.Transparency),
                Color = (self.currenttab == i and _colors.text or _colors.subtext1)
            })

            if self.currenttab == i then
                setvisible(tab.sections,true)
                tab.button.ChangeColor(_colors.base,_colors.overlay)

                for index,section in tab.sections do
                    for i,v in section._dcache do
                        v.Transparency = fetchtrans(v.Transparency)
                    end

                    local section_container = section.section_container
                    local height = _mantle.Size.Y/(tab.side[section.side])
                    local width = _mantle.Size.X/2 - self.padding*2

                    change(section_container,{
                        Position = v2(self.padding+_mantle.Position.X+(section.side == "left" and 0 or width+self.padding*2),(self.padding+_mantle.Position.Y)+(section.sideindex*height)),
                        Size = v2(width,height-self.padding*2),
                        Color = _colors.base
                    })

                    change(section.section_outline,{
                        Position = section_container.Position - v2(1, 1),
                        Size = section_container.Size + v2(2,2),
                        Color = _colors.crust
                    })

                    change(section.buttonbg,{
                        Position = section_container.Position,
                        Size = v2(section_container.Size.X, 20),
                        Color = _colors.crust
                    })

                    for num, sub in section.sections do
                        local section_items = sub.elements
                        local selected = section.index == num

                        local itemStartPosition = (section_container.Position.Y+section.buttonbg.Size.Y+self.padding/2)+1

                        for _, item in section_items do
                            if not selected then
                                item.ignoreVisible = true
                                for i,v in item._dcache do
                                    v.Visible = false
                                end
                                continue
                            else
                                item.ignoreVisible = false
                            end

                            local type = item.class
                            local drawings = item._dcache
                            local containerSize = section_container.Size
                            local containerPos = section_container.Position

                            if type == "toggle" then
                                local togglebutton = item.togglebutton
                                local outline = item.toggleoutline
                                local text = item.text

                                local height = item.height

                                change(togglebutton,{
                                    Size = v2(height,height),
                                    Position = v2(containerPos.X+self.padding+1, itemStartPosition),
                                    Transparency = fetchtrans(togglebutton.Transparency)
                                })
                                
                                change(outline,{
                                    Position = togglebutton.Position - v2(1, 1),
                                    Size = togglebutton.Size + v2(2,3),
                                    Transparency = fetchtrans(outline.Transparency),
                                    Color = _colors.crust
                                })
                                change(text, {
                                    Position = v2(togglebutton.Position.X+height+self.padding*2, centertext(text.Text,togglebutton.Position,togglebutton.Size).Y),
                                    Transparency = fetchtrans(text.Transparency),
                                    Color = _colors.text
                                })

                                if mousebound(togglebutton.Position,togglebutton.Size) and self.keys.mouse1.click then
                                    item.state = not item.state
                                    item.callback(item.state)
                                end
                                
                                if item.state then
                                    togglebutton.ChangeColor(self.colors.teal,self.colors.sapphire)
                                else
                                    togglebutton.ChangeColor(self.colors.mantle,self.colors.crust)
                                end

                                itemStartPosition+=(height+self.padding*2)
                            end
                        end

                        local sbuttonwidth = textbound(sub.name)*1.1
                        local offset = section.sections[num-1] and (section.sections[num-1].button.Position.X+section.sections[num-1].button.Size.X) or section_container.Position.X
                        change(sub.button,{
                            Position = v2(offset,section_container.Position.Y),
                            Size = v2(sbuttonwidth+3,section.buttonbg.Size.Y-2)
                        })

                        change({sub.button,sub.buttontext},{Visible = true, Transparency = fetchtrans(sub.button.Transparency)})

                        if section.index == num then
                            sub.button.ChangeColor(_colors.mantle,_colors.base)
                        else
                            sub.button.ChangeColor(_colors.mantle,_colors.crust)
                        end

                        change(sub.buttontext,{
                            Position = centertext(sub.name,sub.button.Position,sub.button.Size),
                            Color = _colors.text
                        })

                        if mousebound(sub.button.Position,sub.button.Size) and self.keys.mouse1.click then
                            section.index = num
                        end
                    end
                end
            else
                setvisible(tab.sections,false)
                for index,section in tab.sections do
                    for i,section2 in section.sections do
                        for i,v in section2._dcache do
                            v.Visible = false
                        end
                    end
                end
                tab.button.ChangeColor(_colors.mantle,_colors.crust)
            end
        end
    end

    function ui:tab(name)
        local tab = {}

        tab.tabindex = #self.tabs+1
        tab.name = name
        tab.button = createGradient({Size = v2(200,20), ZIndex = 3},self.colors.mantle,self.colors.crust,15)
        tab.text = create("Text",{Text = tab.name, ZIndex = 4, Outline = false})
        tab.buttonoutline = createOutline(tab.button,self.colors.crust,1)

        tab.sections = {}
        tab.side = {
            right = 0,
            left = 0
        }
        tab.menu = self

        tab._dcache = {tab.button,tab.text,tab.buttonoutline}

        tab.section = section

        self.tabs[tab.tabindex] = tab

        return tab
    end

    function addsection(self,name)
        local section = {}
        
        section.colors = self.colors
        section.name = name
        section.section_container = self.section_container
        section.button = createGradient({Position = v2(),Size = v2()},self.colors.mantle,self.colors.base,25)
        section.button.ZIndex = 4
        section.buttontext = create("Text",{
            Text = name,
            Color = self.colors.text,
            ZIndex = 5,
            Outline = false
        })

        section.elements = {}
        section.addtoggle = toggle

        section._dcache = {
            section.button,
            section.buttontext
        }

        table.insert(self.sections,section)

        return section
    end

    function section(self,name,side)
        local section = {}

        local side = side and "right" or "left"

        section.section_container = create("Square",{
            Filled = true,
            Color = self.menu.colors.base,
            ZIndex = 2
        })
        section.section_outline = createOutline(section.section_container,self.menu.colors.crust,1)

        section.buttonbg = create("Square",{
            Filled = true,
            Color = self.menu.colors.crust,
            ZIndex = 3,
        })

        section.button = createGradient({Position = v2(),Size = v2()},self.menu.colors.mantle,self.menu.colors.base,25)
        section.button.ZIndex = 4

        section.buttontext = create("Text",{
            Text = name,
            Color = self.menu.colors.text,
            ZIndex = 5,
            Outline = false
        })
        
        self.side[side] += 1

        section.colors = self.menu.colors
        section.name = name
        section.sections = {section}
        section.index = 1
        section.sideindex = self.side[side]-1
        section.side = side
        section.addsection = addsection

        section.addtoggle = toggle

        section.elements = {}

        section._dcache = {
            section.section_container,
            section.section_outline,
            section.buttonbg,
            section.button,
            section.buttontext
        }

        table.insert(self.sections,section)

        return section
    end

    function setvisible(tbl, visible, visited)
        visited = visited or {}

        if visited[tbl] then return end
        visited[tbl] = true

        for index, value in pairs(tbl) do
            if type(value) == 'table' then
                if value.ignoreVisible then continue end
                if value._dcache then
                    for i,v in value._dcache do
                        v.Visible = visible or false
                    end
                end

                setvisible(value, visible, visited)
            end
        end
    end

    function toggle(self,data)
        local name = data.Name
        local callback = data.Callback

        local toggle = {
            height = 18,
            class = "toggle",
            callback = callback or function() end,
            index = #self.elements+1,
            state = false
        }

        toggle.text = create("Text",{Text = name, Color = self.colors.text,ZIndex = 5,Outline = false})
        toggle.togglebutton = createGradient({Position = v2(),Size = v2()},self.colors.mantle,self.colors.crust,25)
        toggle.togglebutton.ZIndex = 4
        toggle.toggleoutline = createOutline(toggle.togglebutton,self.colors.crust,3)

        toggle._dcache = {
            toggle.togglebutton,
            toggle.toggleoutline,
            toggle.text
        }

        table.insert(self.elements,toggle)
        return toggle
    end
end

-- create ui
local lib = ui:create("chroma.io",{
    size = Vector2.new(500,300)
})

local tab1 = lib:tab("Main")

local main_section = tab1:section("Unwalk",false)

main_section:addtoggle{
    Name = "Enable Unwalk",
    Callback = function(v)
        toggleUnwalk(v)
    end
}

-- main loop
spawn(function()
    while lib.running do
        lib:step()
        wait(0.016)
    end
end)

print("chroma.io loaded!")
print("use - to toggle ui")