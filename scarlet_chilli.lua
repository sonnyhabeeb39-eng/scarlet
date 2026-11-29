local kit, CHILLI_SHIM_SOURCE, compileSource = (function()
    local Kit = {
        Logo = 'rbxassetid://107391174248131',
        AutoDemo = false,
    }

    function Kit.load(opts)
        opts = opts or {}

        local Players, TweenService, UserInputService, HttpService = game:GetService'Players', game:GetService'TweenService', game:GetService'UserInputService', game:GetService'HttpService'
        local player, old = Players.LocalPlayer, rawget(_G, 'ScarletUI')

        if type(old) == 'table' and type(old.Unload) == 'function' then
            pcall(function()
                old:Unload()
            end)
        end

        local C, state, unloadCallbacks, events, tintTargets, name, configName = {
            dark = Color3.fromRGB(239, 242, 245),
            deep = Color3.fromRGB(222, 228, 234),
            rose = Color3.fromRGB(91, 104, 118),
            roseLight = Color3.fromRGB(112, 123, 136),
            white = Color3.fromRGB(32, 42, 52),
            muted = Color3.fromRGB(87, 99, 111),
        }, {}, {}, {}, {}, opts.Title or 'Scarlet Hub', tostring(opts.ConfigName or 'scarlet_hub'):gsub('[^%w_%-]', '')
        local configPath = 'ScarletUI/configs/' .. configName .. '_glass.json'

        local function loadConfig()
            if type(readfile) ~= 'function' then
                return
            end

            pcall(function()
                if type(isfile) == 'function' and not isfile(configPath) then
                    return
                end

                local data = HttpService:JSONDecode(readfile(configPath))

                if type(data) == 'table' then
                    state = data
                end
            end)
        end

        loadConfig()

        local function saveConfig()
            if type(writefile) ~= 'function' then
                return
            end

            pcall(function()
                if type(makefolder) == 'function' then
                    makefolder'ScarletUI'
                    makefolder'ScarletUI/configs'
                end

                writefile(configPath, HttpService:JSONEncode(state))
            end)
        end
        local function make(class, props, parent)
            local inst = Instance.new(class)

            for k, v in pairs(props or {})do
                inst[k] = v
            end

            inst.Parent = parent

            return inst
        end
        local function corner(target, radius)
            return make('UICorner', {
                CornerRadius = UDim.new(0, radius or 12),
            }, target)
        end
        local function stroke(target, color, transparency, thickness)
            return make('UIStroke', {
                Color = color or C.roseLight,
                Transparency = transparency or 0.6,
                Thickness = thickness or 1,
            }, target)
        end
        local function gradient(target, first, second, rotation)
            return make('UIGradient', {
                Rotation = rotation or 110,
                Color = ColorSequence.new(first, second),
            }, target)
        end
        local function label(parent, title, x, y, w, h, size, color, align)
            return make('TextLabel', {
                Name = 'Text',
                BackgroundTransparency = 1,
                Text = tostring(title or ''),
                TextColor3 = color or C.white,
                Font = Enum.Font.GothamMedium,
                TextSize = size or 13,
                TextWrapped = true,
                TextXAlignment = align or Enum.TextXAlignment.Left,
                Position = UDim2.new(0, x, 0, y),
                Size = UDim2.new(1, w, 0, h),
            }, parent)
        end
        local function registerTint(instance, property)
            table.insert(tintTargets, {instance, property})

            return instance
        end

        local gui, mounted = make('ScreenGui', {
            Name = 'Scarlet Hub_FROST_WHITE_V22',
            ResetOnSpawn = false,
            IgnoreGuiInset = true,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            DisplayOrder = 12000,
        }), false

        for _, loc in ipairs{
            game:GetService'CoreGui',
            player and player:FindFirstChildOfClass'PlayerGui',
        }do
            if loc and pcall(function()
                gui.Parent = loc
            end) then
                mounted = true

                break
            end
        end

        if not mounted then
            gui.Parent = player:WaitForChild'PlayerGui'
        end

        local root = make('Frame', {
            Name = 'GlassWorkspace',
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(760, 592),
            BackgroundTransparency = 1,
        }, gui)
        local rootScale, layout, resize, rail, panelTween = make('UIScale', {Scale = 0.78}, root), {
            width = 638,
            height = 552,
            x = 116,
            y = 25,
            mobile = false,
        }, function() end, (make('Frame', {
            Name = 'GlassSidebar',
            Size = UDim2.fromOffset(88, 326),
            Position = UDim2.fromOffset(0, 133),
            BorderSizePixel = 0,
            BackgroundColor3 = C.dark,
            BackgroundTransparency = 0.3,
        }, root))

        corner(rail, 28)
        gradient(rail, Color3.fromRGB(206, 214, 223), Color3.fromRGB(249, 250, 252), 90)
        stroke(rail, Color3.fromRGB(255, 255, 255), 0.16, 1.45)

        for i, dot in ipairs{
            Color3.fromRGB(255, 105, 118),
            Color3.fromRGB(255, 186, 83),
            Color3.fromRGB(59, 219, 147),
        }do
            local d = make('Frame', {
                Size = UDim2.fromOffset(8, 8),
                Position = UDim2.fromOffset(23 + (i - 1) * 16, 27),
                BorderSizePixel = 0,
                BackgroundColor3 = dot,
            }, rail)

            corner(d, 8)
        end

        label(rail, '', 0, 0, 0, 0, 32, C.white, Enum.TextXAlignment.Center)

        local divider, panel = make('Frame', {
            Size = UDim2.fromOffset(48, 1),
            Position = UDim2.fromOffset(20, 64),
            BorderSizePixel = 0,
            BackgroundColor3 = C.roseLight,
            BackgroundTransparency = 0.6,
        }, rail), make('Frame', {
            Name = 'GlassMenu',
            ClipsDescendants = true,
            Position = UDim2.fromOffset(106, 25),
            Size = UDim2.fromOffset(0, 552),
            BackgroundColor3 = C.deep,
            BackgroundTransparency = 0.38,
            BorderSizePixel = 0,
            Visible = false,
        }, root)

        corner(panel, 26)
        gradient(panel, Color3.fromRGB(198, 207, 216), Color3.fromRGB(245, 249, 252), 12)
        stroke(panel, Color3.fromRGB(255, 255, 255), 0.13, 1.5)

        local sheen = make('Frame', {
            Name = 'SoftGlassSheen',
            Position = UDim2.fromOffset(1, 1),
            Size = UDim2.new(1, -2, 0, 148),
            BorderSizePixel = 0,
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BackgroundTransparency = 0.78,
        }, panel)

        corner(sheen, 22)
        gradient(sheen, Color3.fromRGB(255, 255, 255), Color3.fromRGB(204, 215, 226), 90)

        for i, dot in ipairs{
            Color3.fromRGB(229, 131, 137),
            Color3.fromRGB(233, 184, 113),
            Color3.fromRGB(119, 184, 153),
        }do
            local d = make('Frame', {
                Position = UDim2.fromOffset(28 + (i - 1) * 23, 24),
                Size = UDim2.fromOffset(10, 10),
                BorderSizePixel = 0,
                BackgroundColor3 = dot,
            }, panel)

            corner(d, 7)
        end

        local titleLabel = label(panel, name, 26, 54, -52, 42, 29, C.white)

        titleLabel.Font = Enum.Font.GothamBold

        local subtitle = label(panel, 'MENU', 27, 108, -54, 23, 12, C.white)

        subtitle.TextTransparency = 0.15

        local rule, body, footerRule, footerLabel, ui, activeIndex, isOpen, serial, nav = make('Frame', {
            Position = UDim2.fromOffset(26, 146),
            Size = UDim2.new(1, -52, 0, 1),
            BorderSizePixel = 0,
            BackgroundColor3 = C.roseLight,
            BackgroundTransparency = 0.56,
        }, panel), make('Frame', {
            Name = 'TabPages',
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(22, 168),
            Size = UDim2.new(1, -44, 1, -248),
            ClipsDescendants = true,
        }, panel), make('Frame', {
            Position = UDim2.fromOffset(26, 500),
            Size = UDim2.new(1, -52, 0, 1),
            BorderSizePixel = 0,
            BackgroundColor3 = C.roseLight,
            BackgroundTransparency = 0.65,
        }, panel), label(panel, '\u{2726}  Scarlet Hub  \u{2022}  COMBAT PANEL', 28, 510, 
-40, 26, 11, C.white), {
            Window = {ScreenGui = gui},
            Tabs = {},
            Unloaded = false,
        }, 1, false, 0, {}

        local function safeCallback(fn, ...)
            if type(fn) == 'function' then
                local ok, err = pcall(fn, ...)

                if not ok then
                    warn('Virex Glass callback:', err)
                end
            end
        end
        local function displayTab(index)
            if not ui.Tabs[index] then
                return
            end

            activeIndex = index

            for i, tab in ipairs(ui.Tabs)do
                tab.Page.Visible = i == index

                if nav[i] then
                    nav[i].icon.TextColor3 = i == index and C.roseLight or C.white
                    nav[i].bg.BackgroundTransparency = i == index and 0.46 or 1
                    nav[i].mark.Visible = not layout.mobile and i == index
                end
            end

            subtitle.Text = 'MENU   /   ' .. string.upper(ui.Tabs[index].Name)
        end
        local function popup(shouldOpen)
            if ui.Unloaded then
                return
            end

            isOpen = shouldOpen == true

            serial += 1

            local token = serial

            if panelTween then
                panelTween:Cancel()
            end
            if isOpen then
                panel.Visible = true
                panelTween = TweenService:Create(panel, TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    Size = UDim2.fromOffset(layout.width, layout.height),
                    Position = UDim2.fromOffset(layout.x, layout.y),
                })

                panelTween:Play()
            else
                local tween = TweenService:Create(panel, TweenInfo.new(0.26, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
                    Size = UDim2.fromOffset(0, layout.height),
                    Position = UDim2.fromOffset(layout.x, layout.y),
                })

                panelTween = tween

                tween:Play()
                task.spawn(function()
                    tween.Completed:Wait()

                    if token == serial and not isOpen and not ui.Unloaded then
                        panel.Visible = false
                    end
                end)
            end
        end

        local symbols = {
            Dashboard = '\u{2302}',
            Combat = '\u{2694}',
            Visual = '\u{25c7}',
            World = '\u{2727}',
            Player = '\u{265f}',
            Settings = '\u{2699}',
        }

        local function makeRailItem(index, tabName)
            local y = 79 + (index - 1) * 59
            local hit = make('TextButton', {
                Name = 'Tab_' .. tabName,
                Position = UDim2.fromOffset(9, y),
                Size = UDim2.fromOffset(70, 58),
                BackgroundColor3 = Color3.fromRGB(250, 251, 252),
                BackgroundTransparency = 1,
                Text = '',
                AutoButtonColor = false,
                BorderSizePixel = 0,
            }, rail)

            corner(hit, 13)

            local icon, caption = label(hit, symbols[tabName] or '\u{2727}', 0, 4, 0, 29, 24, C.white, Enum.TextXAlignment.Center), label(hit, tabName, 0, 38, 0, 15, 9, C.white, Enum.TextXAlignment.Center)

            caption.TextTransparency = 0.14

            local mark = make('Frame', {
                Visible = false,
                Position = UDim2.fromOffset(-9, 12),
                Size = UDim2.fromOffset(4, 32),
                BorderSizePixel = 0,
                BackgroundColor3 = C.white,
            }, hit)

            corner(mark, 4)

            nav[index] = {
                bg = hit,
                icon = icon,
                mark = mark,
            }

            table.insert(events, hit.Activated:Connect(function()
                local same = index == activeIndex

                if same and isOpen then
                    popup(false)
                else
                    displayTab(index)
                    popup(true)
                end
            end))
        end

        make('Frame', {
            Name = 'MetricsDivider',
            Position = UDim2.fromOffset(20, 147),
            Size = UDim2.fromOffset(48, 1),
            BorderSizePixel = 0,
            BackgroundColor3 = C.roseLight,
            BackgroundTransparency = 0.7,
        }, rail)

        local sidebarStatCount = 0

        function ui.AddSidebarStat(self, o)
            o = o or {}

            sidebarStatCount += 1

            local y = 156 + (sidebarStatCount - 1) * 76

            rail.Size = UDim2.fromOffset(88, math.max(326, y + 94))

            local name = tostring(o.Name or 'STAT')
            local item = make('Frame', {
                Name = 'SidebarStat_' .. name:gsub('%W', ''),
                Position = UDim2.fromOffset(9, y),
                Size = UDim2.fromOffset(70, 65),
                BackgroundTransparency = 0.38,
                BackgroundColor3 = C.deep,
                BorderSizePixel = 0,
            }, rail)

            corner(item, 12)

            local caption = label(item, name, 0, 9, 0, 20, 12, C.white, Enum.TextXAlignment.Center)

            caption.Font = Enum.Font.GothamBold

            local reading = label(item, tostring(o.Initial or '...'), 0, 34, 0, 21, 11, C.roseLight, Enum.TextXAlignment.Center)

            reading.TextWrapped = false

            resize()

            return {
                Instance = item,
                SetValue = function(_, value)
                    if not ui.Unloaded and reading.Parent then
                        reading.Text = tostring(value)
                    end
                end,
            }
        end

        local function handle(row, get, set)
            return {
                Instance = row,
                Get = function()
                    return get()
                end,
                Set = function(_, v)
                    return set(v)
                end,
            }
        end
        local function basicRow(parent, height, text, desc)
            local row = make('Frame', {
                Name = 'GlassRow',
                BackgroundColor3 = Color3.fromRGB(245, 248, 250),
                BackgroundTransparency = 0.32,
                BorderSizePixel = 0,
                Size = UDim2.new(1, -5, 0, height or 56),
            }, parent)

            corner(row, 12)
            stroke(row, Color3.fromRGB(255, 255, 255), 0.27)

            local title = label(row, text or '', 15, 10, -30, 23, 13, C.white)

            if desc and desc ~= '' then
                title.Size = UDim2.new(1, -30, 0, 20)

                label(row, desc, 15, 32, -35, 20, 10, C.muted)
            end

            return row, title
        end
        local function styleAction(btn)
            btn.BorderSizePixel = 0
            btn.BackgroundColor3 = Color3.fromRGB(223, 230, 236)
            btn.BackgroundTransparency = 0.18

            corner(btn, 9)
            registerTint(btn, 'BackgroundColor3')

            btn.TextColor3 = C.white
            btn.Font = Enum.Font.GothamMedium
            btn.TextSize = 12
        end
        local function addControls(section)
            local ctr = {
                Sub = {_page = section},
            }

            function ctr.AddToggle(self, o)
                o = o or {}

                local row = basicRow(section, o.Description and 65 or 53, o.Name, o.Description)
                local bg = make('TextButton', {
                    Position = UDim2.new(1, -62, 0, 16),
                    Size = UDim2.fromOffset(43, 23),
                    Text = '',
                    AutoButtonColor = false,
                    BackgroundColor3 = Color3.fromRGB(180, 190, 199),
                    BorderSizePixel = 0,
                }, row)

                corner(bg, 12)

                local dot = make('Frame', {
                    Size = UDim2.fromOffset(17, 17),
                    Position = UDim2.fromOffset(3, 3),
                    BorderSizePixel = 0,
                    BackgroundColor3 = C.white,
                }, bg)

                corner(dot, 11)

                local value = o.Default == true

                local function set(v, quiet)
                    value = v == true
                    bg.BackgroundColor3 = value and C.rose or Color3.fromRGB(180, 190, 199)
                    dot.Position = UDim2.fromOffset(value and 23 or 3, 3)

                    if not quiet then
                        safeCallback(o.Callback, value)
                    end
                end

                set(value, true)

                local touchHit = make('TextButton', {
                    Name = 'ToggleHitArea',
                    Text = '',
                    BackgroundTransparency = 1,
                    Size = UDim2.fromOffset(64, 44),
                    Position = UDim2.new(1, -72, 0, 5),
                    ZIndex = bg.ZIndex + 2,
                }, row)

                table.insert(events, touchHit.Activated:Connect(function()
                    set(not value)
                end))

                return handle(row, function()
                    return value
                end, set)
            end
            function ctr.AddSlider(self, o)
                o = o or {}

                local row, min, max = basicRow(section, 77, o.Name, o.Description), tonumber(o.Min) or 0, tonumber(o.Max) or 100

                if max <= min then
                    max = min + 1
                end

                local increment = tonumber(o.Increment) or 1

                if increment <= 0 then
                    increment = 1
                end

                local current = tonumber(o.Default) or min
                local valueText = label(row, tostring(current), -58, 13, 35, 18, 12, C.roseLight, Enum.TextXAlignment.Right)

                valueText.Position = UDim2.new(1, -72, 0, 13)

                local bar = make('Frame', {
                    Position = UDim2.new(0, 16, 0, 51),
                    Size = UDim2.new(1, -32, 0, 7),
                    BackgroundColor3 = Color3.fromRGB(180, 190, 200),
                    BorderSizePixel = 0,
                }, row)

                corner(bar, 6)

                local fill = make('Frame', {
                    Size = UDim2.fromScale(0, 1),
                    BackgroundColor3 = C.rose,
                    BorderSizePixel = 0,
                }, bar)

                corner(fill, 6)
                registerTint(fill, 'BackgroundColor3')

                local knob = make('Frame', {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0, 0.5),
                    Size = UDim2.fromOffset(14, 14),
                    BackgroundColor3 = Color3.fromRGB(251, 252, 253),
                    BorderSizePixel = 0,
                }, bar)

                corner(knob, 10)

                local function set(v, quiet)
                    current = math.clamp(tonumber(v) or min, min, max)
                    current = math.clamp(math.floor((current - min) / increment + 0.5) * increment + min, min, max)

                    local t = (current - min) / (max - min)

                    fill.Size = UDim2.fromScale(t, 1)
                    knob.Position = UDim2.fromScale(t, 0.5)
                    valueText.Text = tostring(math.floor(current * 100 + 0.5) / 100) .. tostring(o.Unit or '')

                    if not quiet then
                        safeCallback(o.Callback, current)
                    end
                end

                set(current, true)

                local sliding = false

                local function update(pos)
                    local x = math.clamp((pos.X - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)

                    set(min + (max - min) * x)
                end

                table.insert(events, bar.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        sliding = true

                        update(input.Position)
                    end
                end))
                table.insert(events, UserInputService.InputChanged:Connect(function(
                    input
                )
                    if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                        update(input.Position)
                    end
                end))
                table.insert(events, UserInputService.InputEnded:Connect(function(
                    input
                )
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        sliding = false
                    end
                end))

                return handle(row, function()
                    return current
                end, set)
            end

            local function dropdown(o, multi)
                o = o or {}

                local row, result = basicRow(section, 54, o.Name, o.Description), multi and {} or (o.Default or (o.Options and o.Options[1]) or '')

                if multi and type(o.Default) == 'table' then
                    for k, v in pairs(o.Default)do
                        if v == true and type(k) == 'string' then
                            result[k] = true
                        elseif type(v) == 'string' then
                            result[v] = true
                        end
                    end
                end

                local valueBtn = make('TextButton', {
                    Position = UDim2.new(1, -170, 0, 12),
                    Size = UDim2.fromOffset(155, 30),
                    BackgroundColor3 = Color3.fromRGB(216, 222, 230),
                    BackgroundTransparency = 0.22,
                    Text = '',
                    TextColor3 = C.white,
                    Font = Enum.Font.GothamMedium,
                    TextSize = 11,
                    BorderSizePixel = 0,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    AutoButtonColor = false,
                }, row)

                corner(valueBtn, 7)

                local expanded, optsList = false, o.Options or {}
                local count = math.min(#optsList, 7)
                local extra = make('ScrollingFrame', {
                    Visible = false,
                    Position = UDim2.fromOffset(13, 53),
                    Size = UDim2.new(1, -26, 0, math.max(0, count * 31)),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ScrollBarThickness = 3,
                    CanvasSize = UDim2.new(0, 0, 0, #optsList * 31),
                }, row)

                for idx, option in ipairs(optsList)do
                    local pick = make('TextButton', {
                        Text = tostring(option),
                        Position = UDim2.fromOffset(0, (idx - 1) * 31),
                        Size = UDim2.new(1, -8, 0, 29),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Color3.fromRGB(229, 235, 240),
                        BackgroundTransparency = 0.22,
                        TextColor3 = C.white,
                        Font = Enum.Font.GothamMedium,
                        TextSize = 12,
                    }, extra)

                    corner(pick, 7)
                    table.insert(events, pick.Activated:Connect(function()
                        if multi then
                            result[tostring(option)] = not result[tostring(option)]
                        else
                            result = option
                        end

                        local selections = {}

                        if multi then
                            for k, v in pairs(result)do
                                if v then
                                    table.insert(selections, k)
                                end
                            end

                            table.sort(selections)
                        end

                        valueBtn.Text = multi and (#selections > 0 and table.concat(selections, ', ') or 'Select...') or tostring(result)

                        safeCallback(o.Callback, result)

                        if not multi then
                            expanded = false
                            extra.Visible = false
                            row.Size = UDim2.new(1, -5, 0, 54)
                        end
                    end))
                end

                local function set(v, quiet)
                    if multi then
                        local incoming = v

                        if incoming == result then
                            incoming = {}

                            for k, x in pairs(result)do
                                incoming[k] = x
                            end
                        end

                        result = {}

                        if type(incoming) == 'table' then
                            for k, x in pairs(incoming)do
                                if x == true and type(k) == 'string' then
                                    result[k] = true
                                elseif type(x) == 'string' then
                                    result[x] = true
                                end
                            end
                        end

                        local texts = {}

                        for k, yes in pairs(result)do
                            if yes then
                                table.insert(texts, k)
                            end
                        end

                        table.sort(texts)

                        valueBtn.Text = #texts > 0 and table.concat(texts, ', ') or 'Select...'
                    else
                        result = v
                        valueBtn.Text = tostring(v or 'Select...')
                    end
                    if not quiet then
                        safeCallback(o.Callback, result)
                    end
                end

                set(result, true)
                table.insert(events, valueBtn.Activated:Connect(function()
                    expanded = not expanded
                    extra.Visible = expanded
                    row.Size = UDim2.new(1, -5, 0, expanded and 58 + count * 31 or 54)
                end))

                return handle(row, function()
                    return result
                end, set)
            end

            function ctr.AddDropdown(self, o)
                return dropdown(o, false)
            end
            function ctr.AddMultiDropdown(self, o)
                return dropdown(o, true)
            end
            function ctr.AddButton(self, o)
                o = o or {}

                local row = basicRow(section, 56, o.Name, o.Description)
                local action = make('TextButton', {
                    Name = 'Action',
                    Text = 'RUN  \u{203a}',
                    Position = UDim2.new(1, -92, 0, 11),
                    Size = UDim2.fromOffset(78, 33),
                    AutoButtonColor = true,
                }, row)

                styleAction(action)
                table.insert(events, action.Activated:Connect(function()
                    safeCallback(o.Callback)
                end))

                return {
                    Instance = row,
                    Get = function()
                        return action.Text
                    end,
                    Set = function(_, v)
                        action.Text = tostring(v)
                    end,
                    Click = function()
                        safeCallback(o.Callback)
                    end,
                }
            end
            function ctr.AddParagraph(self, o)
                o = o or {}

                local row, heading = basicRow(section, 68, o.Title or o.Name or 'Info')
                local data = label(row, o.Content or o.Text or '', 15, 32, -28, 27, 12, C.muted)

                data.TextYAlignment = Enum.TextYAlignment.Top

                local function set(v)
                    if type(v) == 'table' then
                        if v.Title or v.Name then
                            heading.Text = tostring(v.Title or v.Name)
                        end
                        if v.Content ~= nil or v.Text ~= nil then
                            data.Text = tostring(v.Content or v.Text)
                        end
                    else
                        data.Text = tostring(v)
                    end
                end

                return {
                    Instance = row,
                    Get = function()
                        return data.Text
                    end,
                    Set = function(_, v)
                        set(v)
                    end,
                }
            end
            function ctr.AddInput(self, o)
                o = o or {}

                local row = basicRow(section, 70, o.Name, o.Description)
                local input = make('TextBox', {
                    Position = UDim2.fromOffset(13, 37),
                    Size = UDim2.new(1, -26, 0, 26),
                    BackgroundColor3 = Color3.fromRGB(244, 247, 250),
                    BackgroundTransparency = 0.27,
                    BorderSizePixel = 0,
                    TextColor3 = C.white,
                    TextSize = 12,
                    Font = Enum.Font.GothamMedium,
                    PlaceholderText = tostring(o.Placeholder or 'Enter value...'),
                    PlaceholderColor3 = C.muted,
                    Text = tostring(o.Default or ''),
                    ClearTextOnFocus = false,
                }, row)

                corner(input, 7)

                local function set(v)
                    input.Text = tostring(v or '')

                    safeCallback(o.Callback, input.Text)
                end

                table.insert(events, input.FocusLost:Connect(function()
                    set(input.Text)
                end))

                return handle(row, function()
                    return input.Text
                end, set)
            end
            function ctr.AddLabel(self, o)
                local row = basicRow(section, 38, (o and (o.Text or o.Name)) or '')

                return {Instance = row}
            end
            function ctr.AddDivider(self)
                return make('Frame', {
                    Size = UDim2.new(1, -12, 0, 1),
                    BackgroundColor3 = C.roseLight,
                    BackgroundTransparency = 0.7,
                    BorderSizePixel = 0,
                }, section)
            end
            function ctr.AddColorPicker(self, o)
                o = o or {}

                local row, current, colors = basicRow(section, 60, o.Name or 'Accent'), o.Default or C.rose, {
                    C.rose,
                    Color3.fromRGB(174, 185, 194),
                    Color3.fromRGB(215, 224, 232),
                    Color3.fromRGB(123, 136, 146),
                    Color3.fromRGB(245, 247, 249),
                }

                for i, color in ipairs(colors)do
                    local chip = make('TextButton', {
                        Text = '',
                        Size = UDim2.fromOffset(24, 24),
                        Position = UDim2.new(1, -(i * 32 + 11), 0, 17),
                        BackgroundColor3 = color,
                        BorderSizePixel = 0,
                    }, row)

                    corner(chip, 13)
                    table.insert(events, chip.Activated:Connect(function()
                        current = color

                        safeCallback(o.Callback, color)
                    end))
                end

                local function set(v)
                    if typeof(v) == 'Color3' then
                        current = v

                        safeCallback(o.Callback, v)
                    end
                end

                return handle(row, function()
                    return current
                end, set)
            end

            return ctr
        end

        function ui.CreateTab(self, o)
            o = o or {}

            local tabName = tostring(o.Name or 'Tab')
            local page = make('ScrollingFrame', {
                Name = 'Page_' .. tabName,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromOffset(0, 0),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = 3,
                ScrollBarImageColor3 = C.roseLight,
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                CanvasSize = UDim2.fromOffset(0, 0),
                Visible = false,
            }, body)

            make('UIListLayout', {
                Padding = UDim.new(0, 13),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }, page)
            make('UIPadding', {
                PaddingBottom = UDim.new(0, 14),
            }, page)

            local tab = {
                Name = tabName,
                Page = page,
                _sections = {},
            }

            function tab.AddSection(self, sectionName)
                local section = make('Frame', {
                    Name = 'Section_' .. tostring(sectionName),
                    Size = UDim2.new(1, -5, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                }, page)

                make('UIListLayout', {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 7),
                }, section)

                local caption = label(section, string.upper(tostring(sectionName)), 4, 0, 
-8, 31, 11, C.white)

                caption.Size = UDim2.new(1, -8, 0, 31)
                caption.LayoutOrder = 0

                table.insert(tab._sections, section)

                return addControls(section)
            end

            table.insert(ui.Tabs, tab)
            makeRailItem(#ui.Tabs, tabName)
            displayTab(activeIndex)
            resize()

            return tab
        end
        function ui.SetVisible(self, visible)
            popup(visible == true)
        end
        function ui.Toggle(self)
            popup(not isOpen)
        end
        function ui.GetAccent(self)
            return C.rose
        end
        function ui.Accent(self, value)
            if typeof(value) ~= 'Color3' then
                return false
            end

            C.rose = value

            for _, pair in ipairs(tintTargets)do
                if pair[1].Parent then
                    pcall(function()
                        pair[1][pair[2] ] = value
                    end)
                end
            end

            return true
        end
        function ui.SetTheme(self, nameOrPalette)
            local presets = {
                Frost = Color3.fromRGB(91, 104, 118),
                Silver = Color3.fromRGB(158, 171, 183),
                Pearl = Color3.fromRGB(199, 209, 219),
                Slate = Color3.fromRGB(104, 119, 134),
                Graphite = Color3.fromRGB(66, 79, 90),
            }

            if type(nameOrPalette) == 'string' then
                return self:Accent(presets[nameOrPalette] or C.rose)
            end
            if type(nameOrPalette) == 'table' and typeof(nameOrPalette.Accent) == 'Color3' then
                return self:Accent(nameOrPalette.Accent)
            end

            return false
        end
        function ui.ThemeNames(self)
            return {
                'Frost',
                'Silver',
                'Pearl',
                'Slate',
                'Graphite',
            }
        end
        function ui.AccentPresets(self)
            return {
                {
                    name = 'Frost',
                    color = C.rose,
                },
            }
        end
        function ui.ThemeColor(self, key, fallback)
            if key == 'Accent' or key == 'HotbarDot' then
                return C.rose
            end
            if key == 'White' or key == 'Text' then
                return C.white
            end
            if key == 'TextDim' or key == 'TextGray' then
                return C.muted
            end

            return fallback
        end
        function ui.Get(self, flag, default)
            local v = state[tostring(flag)]

            if v == nil then
                return default
            end

            return v
        end
        function ui.Set(self, flag, value)
            state[tostring(flag)] = value

            saveConfig()
        end
        function ui.SaveConfig(self)
            saveConfig()
        end
        function ui.LoadConfig(self)
            loadConfig()
        end
        function ui.ListConfigs(self)
            return {configName}
        end
        function ui.Notify(self, o)
            o = o or {}

            local toast = make('Frame', {
                Size = UDim2.fromOffset(270, 60),
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.new(0.5, 0, 1, -20),
                BackgroundColor3 = C.dark,
                BackgroundTransparency = 0.24,
                BorderSizePixel = 0,
            }, gui)

            corner(toast, 13)
            stroke(toast, Color3.fromRGB(255, 255, 255), 0.18)
            label(toast, o.Title == 'VIREX' and 'Scarlet Hub' or (o.Title or name), 13, 7, 
-22, 18, 14, C.white)
            label(toast, o.Content or o.Text or '', 13, 27, -22, 30, 11, C.muted)
            task.delay(tonumber(o.Duration) or 3, function()
                if toast.Parent then
                    toast:Destroy()
                end
            end)
        end
        function ui.OnUnload(self, fn)
            if type(fn) == 'function' then
                table.insert(unloadCallbacks, fn)
            end
        end
        function ui.Unload(self)
            if self.Unloaded then
                return
            end

            self.Unloaded = true

            for _, fn in ipairs(unloadCallbacks)do
                pcall(fn)
            end
            for _, e in ipairs(events)do
                pcall(function()
                    e:Disconnect()
                end)
            end

            pcall(function()
                gui:Destroy()
            end)

            if rawget(_G, 'ScarletUI') == self then
                _G.ScarletUI = nil
            end
        end

        ui.Destroy = ui.Unload
        ui.Window.Destroy = function()
            ui:Unload()
        end
        _G.ScarletUI = ui
        resize = function()
            local camera = workspace.CurrentCamera

            if not camera or ui.Unloaded then
                return
            end

            local vp = camera.ViewportSize

            if vp.X < 1 or vp.Y < 1 then
                return
            end

            local mobile = UserInputService.TouchEnabled and (not UserInputService.KeyboardEnabled or math.min(vp.X, vp.Y) < 600)
            local compact = mobile or vp.X < 640

            layout.mobile = compact
            serial = serial + 1

            if panelTween then
                panelTween:Cancel()
            end

            local scale, width, height

            if compact then
                scale = math.min(0.9, (vp.X - 24) / 340, (vp.Y - 24) / 310)
                scale = math.max(0.1, scale)
                width = math.min(vp.X < vp.Y and 460 or 700, (vp.X - 24) / scale)
                height = math.min(650, (vp.Y - 24) / scale)
                layout.x, layout.y, layout.width, layout.height = 0, 84, width, height - 84
                rail.Position = UDim2.fromOffset(0, 0)
                rail.Size = UDim2.fromOffset(width, 72)
                titleLabel.Position = UDim2.fromOffset(18, 8)
                titleLabel.Size = UDim2.new(1, -36, 0, 32)
                titleLabel.TextSize = 23
                subtitle.Position = UDim2.fromOffset(19, 40)
                rule.Position = UDim2.fromOffset(18, 66)
                rule.Size = UDim2.new(1, -36, 0, 1)
                body.Position = UDim2.fromOffset(12, 76)
                body.Size = UDim2.new(1, -24, 1, -110)
                sheen.Size = UDim2.new(1, -2, 0, 70)
            else
                scale = math.min(0.78, (vp.X - 32) / 760, (vp.Y - 32) / 592)
                width, height = 760, 592
                layout.x, layout.y, layout.width, layout.height = 116, 25, 638, 552
                rail.Position = UDim2.fromOffset(0, 133)
                rail.Size = UDim2.fromOffset(88, 326)
                titleLabel.Position = UDim2.fromOffset(26, 54)
                titleLabel.Size = UDim2.new(1, -52, 0, 42)
                titleLabel.TextSize = 29
                subtitle.Position = UDim2.fromOffset(27, 108)
                rule.Position = UDim2.fromOffset(26, 146)
                rule.Size = UDim2.new(1, -52, 0, 1)
                body.Position = UDim2.fromOffset(22, 168)
                body.Size = UDim2.new(1, -44, 1, -248)
                sheen.Size = UDim2.new(1, -2, 0, 148)
            end

            rootScale.Scale = scale
            root.Size = UDim2.fromOffset(width, height)
            root.Position = UDim2.fromScale(0.5, 0.5)
            panel.Position = UDim2.fromOffset(layout.x, layout.y)
            panel.Size = UDim2.fromOffset(isOpen and layout.width or 0, layout.height)
            panel.Visible = isOpen
            footerRule.Position = UDim2.new(0, 18, 1, -32)
            footerRule.Size = UDim2.new(1, -36, 0, 1)
            footerLabel.Position = UDim2.new(0, 18, 1, -28)
            footerLabel.TextSize = compact and 10 or 11
            divider.Visible = not compact

            local metricsDivider = rail:FindFirstChild'MetricsDivider'

            if metricsDivider then
                metricsDivider.Visible = not compact
            end

            for _, child in ipairs(panel:GetChildren())do
                if child:IsA'Frame' and child.Size == UDim2.fromOffset(10, 10) then
                    child.Visible = not compact
                end
            end
            for _, child in ipairs(rail:GetChildren())do
                if child:IsA'Frame' and child.Size == UDim2.fromOffset(8, 8) then
                    child.Visible = not compact
                end
            end
            for i, entry in ipairs(nav)do
                entry.bg.Position = compact and UDim2.fromOffset(10 + (i - 1) * 76, 7) or UDim2.fromOffset(9, 79 + (i - 1) * 59)
                entry.mark.Visible = not compact and i == activeIndex
            end

            local metricIndex = 0

            for _, child in ipairs(rail:GetChildren())do
                if child.Name:match'^SidebarStat_' then
                    metricIndex = metricIndex + 1

                    local metricWidth = compact and math.max(70, (width - 106) / 2) or 70

                    child.Position = compact and UDim2.fromOffset(94 + (metricIndex - 1) * (metricWidth + 4), 7) or UDim2.fromOffset(9, 156 + (metricIndex - 1) * 76)
                    child.Size = UDim2.fromOffset(metricWidth, compact and 58 or 65)
                end
            end
        end

        local viewportConnection

        local function bindCamera()
            if viewportConnection then
                viewportConnection:Disconnect()
            end

            local camera = workspace.CurrentCamera

            if camera then
                viewportConnection = camera:GetPropertyChangedSignal'ViewportSize':Connect(resize)
            end

            resize()
        end

        table.insert(events, workspace:GetPropertyChangedSignal'CurrentCamera':Connect(bindCamera))
        ui:OnUnload(function()
            if viewportConnection then
                viewportConnection:Disconnect()
            end
        end)
        bindCamera()

        local dragging, dragInput, startMouse, startPos = false

        local function beginDrag(input)
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
                return
            end

            dragging = true
            dragInput = input
            startMouse = input.Position
            startPos = root.Position
        end

        table.insert(events, rail.InputBegan:Connect(function(input)
            if not layout.mobile and input.Position.Y < rail.AbsolutePosition.Y + 60 * rootScale.Scale then
                beginDrag(input)
            end
        end))
        table.insert(events, panel.InputBegan:Connect(function(input)
            if input.Position.Y < panel.AbsolutePosition.Y + (layout.mobile and 66 or 145) * rootScale.Scale then
                beginDrag(input)
            end
        end))
        table.insert(events, UserInputService.InputChanged:Connect(function(
            input
        )
            if not dragging then
                return
            end
            if input == dragInput or (dragInput.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement) then
                local camera = workspace.CurrentCamera

                if not camera then
                    return
                end

                local vp, delta, halfX, halfY = camera.ViewportSize, input.Position - startMouse, root.Size.X.Offset * rootScale.Scale / 2, root.Size.Y.Offset * rootScale.Scale / 2
                local x, y = startPos.X.Scale * vp.X + startPos.X.Offset + delta.X, startPos.Y.Scale * vp.Y + startPos.Y.Offset + delta.Y

                root.Position = UDim2.fromOffset(math.clamp(x, halfX + 8, math.max(halfX + 8, vp.X - halfX - 8)), math.clamp(y, halfY + 8, math.max(halfY + 8, vp.Y - halfY - 8)))
            end
        end))
        table.insert(events, UserInputService.InputEnded:Connect(function(
            input
        )
            if input == dragInput then
                dragging = false
                dragInput = nil
            end
        end))

        return ui
    end

    return Kit
end)(), '  \n--[[  \n\tchilli_virex_shim.lua - Chilli Hub API on top of the ScarletUI kit.  \n  \n\tThe hub in chilli.lua was written against the Chilli Library, which it used  \n\tto download from GitHub at startup. This file provides the same API on top of  \n\tscarlet_ui.lua instead, so the ~4700 lines of game logic below the header  \n\tstay byte for byte identical: every CreateToggle / CreateSection / Finalize  \n\tcall in the hub keeps working and is drawn by Virex.  \n  \n\tAPI implemented (only what the hub actually calls):  \n  \n\t\tlibrary:CreateWindow{ Name, DefaultTab, Subtitle }  \n\t\tlibrary.Notify( title, content, duration )      -- note: no self  \n\t\tlibrary:Finalize{ Window, MainTab, ShowMainTab }  \n\t\tlibrary.ManualQuickDefaults                      -- accepted, unused  \n  \n\t\twindow:CreateTab{ Name, SectionsExpanded, Side }  \n\t\twindow:GetDefaultTab()  \n\t\twindow:CreateState{ Name, Default }  \n\t\twindow:Toggle() / window:Open()  \n  \n\t\ttab:CreateSection{ Name, Expanded }  \n  \n\t\tsection:CreateToggle{ Name, Default, Callback }  \n\t\tsection:CreateSlider{ Name, Min, Max, Default, Increment, AllowDecimals, Unit, SubOf, Callback }  \n\t\tsection:CreateDropdown{ Name, Options, Default, SubOf, Callback }  \n\t\tsection:CreateMultiDropdown{ Name, Options, Default, SubOf, Callback }  \n\t\tsection:CreateButton{ Name, ButtonText, Callback }  \n\t\tsection:CreateText{ Name, Text }  \n\t\tsection:CreateInput{ Name, Placeholder, Default, MaxLength, Callback }  \n\t\tsection:CreateCanvas{ ... }                     -- deliberately absent  \n  \n\tEvery element comes back as a plain Lua table with Get / Set / Instance  \n\t(buttons also Click). The hub reads toggle state through  \n\thandle._controller.GetValue or handle.Get, and passes the result of  \n\trawget(handle, "Instance") to its flag registrar, so both shapes are kept.  \n  \n\tThree Chilli features have no Virex equivalent and degrade instead:  \n  \n\t\t* CreateCanvas is not provided, so the hub takes the fallback branch it  \n\t\t  already has for exactly this case and shows the Discord link as a  \n\t\t  plain text row plus the copy button.  \n\t\t* Expanded / SectionsExpanded are accepted and ignored: Virex sections  \n\t\t  are not collapsible, and hiding a section behind a header that cannot  \n\t\t  be clicked open would strand its toggles.  \n\t\t* ManualQuickDefaults (the pin / hotbar layout) is stored and ignored;  \n\t\t  the kit\'s own Settings tab provides theming instead.  \n]]  \n  \nlocal function makeChilli(kit)  \n\tlocal Chilli = {}  \n  \n\tlocal active = nil  \n  \n\t-- The kit\'s own logo, for the hub\'s floating button to show instead of a  \n\t-- hardcoded image id.  \n\tChilli.Logo = kit.Logo  \n  \n\tlocal FALLBACK_ACCENT = Color3.fromRGB(0, 235, 255)  \n  \n\t-- Read a colour out of the theme that is live right now, so anything the hub  \n\t-- draws outside the window (the floating button) matches the menu.  \n\tfunction Chilli:GetAccentColor()  \n\t\tif active then  \n\t\t\tlocal ok, accent = pcall(function()  \n\t\t\t\treturn active:GetAccent()  \n\t\t\tend)  \n  \n\t\t\tif ok and typeof(accent) == "Color3" then  \n\t\t\t\treturn accent  \n\t\t\tend  \n\t\tend  \n  \n\t\treturn FALLBACK_ACCENT  \n\tend  \n  \n\tfunction Chilli:GetThemeColor(key, fallback)  \n\t\tif active then  \n\t\t\tlocal ok, color = pcall(function()  \n\t\t\t\treturn active:ThemeColor(key, fallback)  \n\t\t\tend)  \n  \n\t\t\tif ok and typeof(color) == "Color3" then  \n\t\t\t\treturn color  \n\t\t\tend  \n\t\tend  \n  \n\t\treturn fallback  \n\tend  \n  \n\t-- A Chilli element handle. The Virex handle stays private so this table can  \n\t-- carry the extra fields the hub pokes at (._configIgnored, .State) without  \n\t-- writing onto the library\'s handle table.  \n\tlocal function wrap(zh, cache)  \n\t\tlocal handle = {  \n\t\t\tInstance = zh and zh.Instance or nil,  \n\t\t}  \n  \n\t\tlocal function readVirex()  \n\t\t\tif not zh then  \n\t\t\t\treturn nil  \n\t\t\tend  \n  \n\t\t\t-- Get/Set on a Virex handle ignore self, but calling them this way  \n\t\t\t-- works whether or not that is still true.  \n\t\t\tlocal ok, value = pcall(function()  \n\t\t\t\treturn zh:Get()  \n\t\t\tend)  \n  \n\t\t\tif ok then  \n\t\t\t\treturn value  \n\t\t\tend  \n  \n\t\t\treturn nil  \n\t\tend  \n  \n\t\tfunction handle:Get()  \n\t\t\tlocal value = readVirex()  \n  \n\t\t\tif value ~= nil then  \n\t\t\t\tcache.value = value  \n\t\t\tend  \n  \n\t\t\treturn cache.value  \n\t\tend  \n  \n\t\tfunction handle:Set(value)  \n\t\t\tcache.value = value  \n  \n\t\t\tif zh then  \n\t\t\t\tpcall(function()  \n\t\t\t\t\tzh:Set(value)  \n\t\t\t\tend)  \n\t\t\tend  \n\t\tend  \n  \n\t\t-- Some hub code reads .GetValue, so keep it as an alias.  \n\t\thandle.GetValue = handle.Get  \n  \n\t\t-- Chilli\'s state reader checks handle._controller.GetValue() *first*, and  \n\t\t-- its guard is `type(controller) == "table" and ...`. With no _controller  \n\t\t-- that guard evaluates to the boolean false, which the reader accepts as  \n\t\t-- a real answer and returns immediately - so it never falls through to  \n\t\t-- Get/GetValue and every toggle in the hub reads false forever. Real  \n\t\t-- Chilli handles always carry this, so it has to be here too.  \n\t\thandle._controller = {  \n\t\t\tGetValue = function()  \n\t\t\t\treturn handle:Get()  \n\t\t\tend,  \n\t\t\t-- Chilli also writes through the controller, dot-called with an  \n\t\t\t-- extra trailing argument: controller.SetValue(value, false).  \n\t\t\tSetValue = function(value)  \n\t\t\t\treturn handle:Set(value)  \n\t\t\tend,  \n\t\t}  \n  \n\t\treturn handle  \n\tend  \n  \n\t-- Chilli\'s multi dropdown hands the callback a table of option -> true.  \n\t-- Normalise whatever the library passes (a set, a plain list, a bare string)  \n\t-- into that shape, so the hub\'s own normaliser is a no-op either way.  \n\tlocal function selectionSet(selected)  \n\t\tlocal out = {}  \n  \n\t\tif type(selected) == "string" then  \n\t\t\tout[selected] = true  \n\t\telseif type(selected) == "table" then  \n\t\t\tfor key, value in pairs(selected) do  \n\t\t\t\tif value == true and type(key) == "string" then  \n\t\t\t\t\tout[key] = true  \n\t\t\t\telseif type(value) == "string" then  \n\t\t\t\t\tout[value] = true  \n\t\t\t\tend  \n\t\t\tend  \n\t\tend  \n  \n\t\treturn out  \n\tend  \n  \n\t-- SubOf nests an element under a parent toggle. Virex has no such link, so  \n\t-- the dependent\'s visibility is driven from the parent\'s callback instead.  \n\t-- Parent handles are ours, so a table on the side is the cheapest place to  \n\t-- keep the list.  \n\tlocal function linkTo(parent, instance)  \n\t\tif type(parent) ~= "table" then  \n\t\t\treturn  \n\t\tend  \n  \n\t\t-- GuiObject rather than Instance: Visible only exists on the former, and  \n\t\t-- narrowing here is also what tells the analyzer the write below is legal.  \n\t\tif typeof(instance) ~= "Instance" or not instance:IsA("GuiObject") then  \n\t\t\treturn  \n\t\tend  \n  \n\t\tparent._dependents = parent._dependents or {}  \n  \n\t\ttable.insert(parent._dependents, instance)  \n  \n\t\tpcall(function()  \n\t\t\tinstance.Visible = parent:Get() == true  \n\t\tend)  \n\tend  \n  \n\tlocal function makeSection(name, container)  \n\t\tlocal section = { Name = name }  \n  \n\t\t-- Virex\'s element handles are only { Get, Set }, so there is no Instance  \n\t\t-- to hide when SubOf nests one element under another. The row it drew is  \n\t\t-- still in the section\'s page, so snapshot the page before the element is  \n\t\t-- added and diff afterwards: the shallowest frame that is new is that  \n\t\t-- element\'s row.  \n\t\t--  \n\t\t-- Matching on the label text instead would be wrong. The shallowest frame  \n\t\t-- carrying a name is the section\'s content frame, which holds every row in  \n\t\t-- the section, so hiding it as one dependent blanks the whole section.  \n\t\t-- The clean check below rejects any candidate holding a pre-existing row.  \n\t\tlocal function page()  \n\t\t\tlocal sub = container.Sub  \n  \n\t\t\treturn sub and sub._page or nil  \n\t\tend  \n  \n\t\tlocal function snapshot(root)  \n\t\t\tlocal set = {}  \n  \n\t\t\tif typeof(root) == "Instance" then  \n\t\t\t\tfor _, d in ipairs(root:GetDescendants()) do  \n\t\t\t\t\tset[d] = true  \n\t\t\t\tend  \n\t\t\tend  \n  \n\t\t\treturn set  \n\t\tend  \n  \n\t\tlocal function attach(handle, before)  \n\t\t\tlocal root = page()  \n  \n\t\t\tif typeof(root) ~= "Instance" then  \n\t\t\t\treturn handle  \n\t\t\tend  \n  \n\t\t\tlocal best, bestDepth = nil, math.huge  \n  \n\t\t\tfor _, d in ipairs(root:GetDescendants()) do  \n\t\t\t\tif not before[d] and d:IsA("Frame") then  \n\t\t\t\t\tlocal depth, q = 0, d.Parent  \n  \n\t\t\t\t\twhile q and q ~= root do  \n\t\t\t\t\t\tdepth = depth + 1  \n\t\t\t\t\t\tq = q.Parent  \n\t\t\t\t\tend  \n  \n\t\t\t\t\tif depth < bestDepth then  \n\t\t\t\t\t\t-- A row is built fresh, so every descendant of it is new  \n\t\t\t\t\t\t-- too. Anything pre-existing means this frame is a shared  \n\t\t\t\t\t\t-- ancestor and must never be hidden as one dependent.  \n\t\t\t\t\t\tlocal clean = true  \n  \n\t\t\t\t\t\tfor _, x in ipairs(d:GetDescendants()) do  \n\t\t\t\t\t\t\tif before[x] then  \n\t\t\t\t\t\t\t\tclean = false  \n  \n\t\t\t\t\t\t\t\tbreak  \n\t\t\t\t\t\t\tend  \n\t\t\t\t\t\tend  \n  \n\t\t\t\t\t\tif clean then  \n\t\t\t\t\t\t\tbest, bestDepth = d, depth  \n\t\t\t\t\t\tend  \n\t\t\t\t\tend  \n\t\t\t\tend  \n\t\t\tend  \n  \n\t\t\thandle.Instance = best  \n  \n\t\t\treturn handle  \n\t\tend  \n  \n\t\tfunction section:CreateToggle(o)  \n\t\t\to = o or {}  \n  \n\t\t\tlocal cache = { value = o.Default == true }  \n\t\t\tlocal dependents = {}  \n  \n\t\t\t-- Every instance that named this toggle as its SubOf. Held here  \n\t\t\t-- rather than on the handle because the callback below is built  \n\t\t\t-- before the handle exists.  \n\t\t\tlocal before = snapshot(page())  \n  \n\t\t\tlocal handle = wrap(  \n\t\t\t\tcontainer:AddToggle({  \n\t\t\t\t\tName = o.Name,  \n\t\t\t\t\tDescription = o.Description,  \n\t\t\t\t\tDefault = o.Default == true,  \n\t\t\t\t\tCallback = function(on)  \n\t\t\t\t\t\tcache.value = on == true  \n  \n\t\t\t\t\t\tfor _, instance in ipairs(dependents) do  \n\t\t\t\t\t\t\tpcall(function()  \n\t\t\t\t\t\t\t\tinstance.Visible = cache.value  \n\t\t\t\t\t\t\tend)  \n\t\t\t\t\t\tend  \n  \n\t\t\t\t\t\tif type(o.Callback) == "function" then  \n\t\t\t\t\t\t\tpcall(o.Callback, cache.value)  \n\t\t\t\t\t\tend  \n\t\t\t\t\tend,  \n\t\t\t\t}),  \n\t\t\t\tcache  \n\t\t\t)  \n  \n\t\t\thandle._dependents = dependents  \n  \n\t\t\tattach(handle, before)  \n  \n\t\t\treturn handle  \n\t\tend  \n  \n\t\tfunction section:CreateSlider(o)  \n\t\t\to = o or {}  \n  \n\t\t\tlocal cache = { value = o.Default }  \n\t\t\tlocal before = snapshot(page())  \n  \n\t\t\tlocal handle = wrap(  \n\t\t\t\tcontainer:AddSlider({  \n\t\t\t\t\tName = o.Name,  \n\t\t\t\t\tDescription = o.Description,  \n\t\t\t\t\tMin = o.Min,  \n\t\t\t\t\tMax = o.Max,  \n\t\t\t\t\tDefault = o.Default,  \n\t\t\t\t\tIncrement = o.Increment,  \n\t\t\t\t\tUnit = o.Unit,  \n\t\t\t\t\tCallback = function(value)  \n\t\t\t\t\t\tcache.value = value  \n  \n\t\t\t\t\t\tif type(o.Callback) == "function" then  \n\t\t\t\t\t\t\tpcall(o.Callback, value)  \n\t\t\t\t\t\tend  \n\t\t\t\t\tend,  \n\t\t\t\t}),  \n\t\t\t\tcache  \n\t\t\t)  \n  \n\t\t\tattach(handle, before)  \n  \n\t\t\tlinkTo(o.SubOf, handle.Instance)  \n  \n\t\t\treturn handle  \n\t\tend  \n  \n\t\tfunction section:CreateDropdown(o)  \n\t\t\to = o or {}  \n  \n\t\t\tlocal cache = { value = o.Default }  \n\t\t\tlocal before = snapshot(page())  \n  \n\t\t\tlocal handle = wrap(  \n\t\t\t\tcontainer:AddDropdown({  \n\t\t\t\t\tName = o.Name,  \n\t\t\t\t\tDescription = o.Description,  \n\t\t\t\t\tOptions = o.Options,  \n\t\t\t\t\tDefault = o.Default,  \n\t\t\t\t\tSearchable = o.Searchable,  \n\t\t\t\t\tCallback = function(value)  \n\t\t\t\t\t\tcache.value = value  \n  \n\t\t\t\t\t\tif type(o.Callback) == "function" then  \n\t\t\t\t\t\t\tpcall(o.Callback, value)  \n\t\t\t\t\t\tend  \n\t\t\t\t\tend,  \n\t\t\t\t}),  \n\t\t\t\tcache  \n\t\t\t)  \n  \n\t\t\tattach(handle, before)  \n  \n\t\t\tlinkTo(o.SubOf, handle.Instance)  \n  \n\t\t\treturn handle  \n\t\tend  \n  \n\t\tfunction section:CreateMultiDropdown(o)  \n\t\t\to = o or {}  \n  \n\t\t\tlocal cache = { value = selectionSet(o.Default) }  \n\t\t\tlocal before = snapshot(page())  \n  \n\t\t\tlocal handle = wrap(  \n\t\t\t\tcontainer:AddMultiDropdown({  \n\t\t\t\t\tName = o.Name,  \n\t\t\t\t\tDescription = o.Description,  \n\t\t\t\t\tOptions = o.Options,  \n\t\t\t\t\tDefault = o.Default,  \n\t\t\t\t\tCallback = function(selected)  \n\t\t\t\t\t\tcache.value = selectionSet(selected)  \n  \n\t\t\t\t\t\tif type(o.Callback) == "function" then  \n\t\t\t\t\t\t\tpcall(o.Callback, cache.value)  \n\t\t\t\t\t\tend  \n\t\t\t\t\tend,  \n\t\t\t\t}),  \n\t\t\t\tcache  \n\t\t\t)  \n  \n\t\t\tattach(handle, before)  \n  \n\t\t\tlinkTo(o.SubOf, handle.Instance)  \n  \n\t\t\treturn handle  \n\t\tend  \n  \n\t\tfunction section:CreateButton(o)  \n\t\t\to = o or {}  \n  \n\t\t\t-- Chilli splits the row label (Name) from the button face (ButtonText).  \n\t\t\t-- Virex has one label, so the button text wins and Name becomes the  \n\t\t\t-- description when the two differ.  \n\t\t\tlocal label = o.ButtonText or o.Name  \n\t\t\tlocal description = o.Description  \n  \n\t\t\tif description == nil and o.ButtonText ~= nil then  \n\t\t\t\tdescription = o.Name  \n\t\t\tend  \n  \n\t\t\tlocal handle = wrap(  \n\t\t\t\tcontainer:AddButton({  \n\t\t\t\t\tName = label,  \n\t\t\t\t\tDescription = description,  \n\t\t\t\t\tCallback = o.Callback,  \n\t\t\t\t}),  \n\t\t\t\t{ value = label }  \n\t\t\t)  \n  \n\t\t\tfunction handle:Click()  \n\t\t\t\tif type(o.Callback) == "function" then  \n\t\t\t\t\tpcall(o.Callback)  \n\t\t\t\tend  \n\t\t\tend  \n  \n\t\t\treturn handle  \n\t\tend  \n  \n\t\t-- Chilli\'s CreateText is a labelled read-only value, which is what a  \n\t\t-- Virex paragraph is.  \n\t\tfunction section:CreateText(o)  \n\t\t\to = o or {}  \n  \n\t\t\tlocal cache = { value = o.Text }  \n  \n\t\t\treturn wrap(  \n\t\t\t\tcontainer:AddParagraph({  \n\t\t\t\t\tTitle = o.Name,  \n\t\t\t\t\tContent = tostring(o.Text or ""),  \n\t\t\t\t}),  \n\t\t\t\tcache  \n\t\t\t)  \n\t\tend  \n  \n\t\tfunction section:CreateInput(o)  \n\t\t\to = o or {}  \n  \n\t\t\tlocal cache = { value = o.Default }  \n\t\t\tlocal handle = wrap(  \n\t\t\t\tcontainer:AddInput({  \n\t\t\t\t\tName = o.Name,  \n\t\t\t\t\tDescription = o.Description,  \n\t\t\t\t\tPlaceholder = o.Placeholder,  \n\t\t\t\t\tDefault = o.Default,  \n\t\t\t\t\tMaxLength = o.MaxLength,  \n\t\t\t\t\tCallback = function(value)  \n\t\t\t\t\t\tcache.value = value  \n  \n\t\t\t\t\t\tif type(o.Callback) == "function" then  \n\t\t\t\t\t\t\tpcall(o.Callback, value)  \n\t\t\t\t\t\tend  \n\t\t\t\t\tend,  \n\t\t\t\t}),  \n\t\t\t\tcache  \n\t\t\t)  \n  \n\t\t\t-- The hub marks this input as not worth persisting and pokes a State  \n\t\t\t-- table if one is there. Both are plain fields on our own table.  \n\t\t\thandle.State = { _registered = true, _configIgnored = true }  \n\t\t\thandle.GetText = handle.Get  \n  \n\t\t\treturn handle  \n\t\tend  \n  \n\t\treturn section  \n\tend  \n  \n  \n\tlocal function makeTab(name, ztab)  \n\t\tlocal tab = { Name = name }  \n  \n\t\tfunction tab:CreateSection(o)  \n\t\t\to = o or {}  \n  \n\t\t\treturn makeSection(tostring(o.Name or "Section"), ztab:AddSection(tostring(o.Name or "Section")))  \n\t\tend  \n  \n\t\treturn tab  \n\tend  \n  \n\tfunction Chilli:CreateWindow(o)  \n\t\to = o or {}  \n  \n\t\tlocal previous = active  \n  \n\t\tif previous and type(previous.Unload) == "function" then  \n\t\t\tpcall(previous.Unload, previous)  \n\t\tend  \n  \n\t\tlocal title = tostring(o.Name or "Hub")  \n\t\tlocal ui = kit.load({  \n\t\t\tTitle = title,  \n\t\t\tSubtitle = o.Subtitle,  \n\t\t\t-- Chilli wrote its config under the hub name; keep the same slug so an  \n\t\t\t-- existing Chilli install is not silently orphaned.  \n\t\t\tConfigName = title:gsub("[^%w%-_]", ""),  \n\t\t})  \n  \n\t\tactive = ui  \n  \n\t\tlocal window = { Name = title, _tabs = {} }  \n  \n\t\t-- Chilli\'s CreateWindow made its DefaultTab up front and handed it back  \n\t\t-- from GetDefaultTab, so the default tab has to exist before any other  \n\t\t-- CreateTab call - Virex shows the first tab added.  \n\t\tlocal defaultName = tostring(o.DefaultTab or "Main")  \n  \n\t\tlocal function getTab(name)  \n\t\t\tlocal existing = window._tabs[name]  \n  \n\t\t\tif existing then  \n\t\t\t\treturn existing  \n\t\t\tend  \n  \n\t\t\tlocal made = makeTab(name, ui:CreateTab({ Name = name }))  \n  \n\t\t\twindow._tabs[name] = made  \n  \n\t\t\treturn made  \n\t\tend  \n  \n\t\twindow.DefaultTab = getTab(defaultName)  \n\t\twindow.GetDefaultTab = function()  \n\t\t\treturn window.DefaultTab  \n\t\tend  \n  \n\t\tfunction window:CreateTab(tabOptions)  \n\t\t\ttabOptions = tabOptions or {}  \n  \n\t\t\treturn getTab(tostring(tabOptions.Name or "Tab"))  \n\t\tend  \n  \n\t\t-- A key/value slot the hub reads and writes as a table, e.g. the saved  \n\t\t-- position of the FPS overlay. Backed by the library\'s config store so it  \n\t\t-- survives a restart the way Chilli\'s did.  \n\t\tfunction window:CreateState(stateOptions)  \n\t\t\tstateOptions = stateOptions or {}  \n  \n\t\t\tlocal flag = "ScarletState." .. tostring(stateOptions.Name or "State")  \n\t\t\tlocal stored = ui:Get(flag, nil)  \n  \n\t\t\tif type(stored) ~= "table" then  \n\t\t\t\tstored = stateOptions.Default  \n\t\t\tend  \n  \n\t\t\tlocal state = { value = stored }  \n  \n\t\t\tlocal handle = {}  \n  \n\t\t\tfunction handle:Get()  \n\t\t\t\tlocal value = ui:Get(flag, nil)  \n  \n\t\t\t\tif type(value) == "table" then  \n\t\t\t\t\tstate.value = value  \n\t\t\t\tend  \n  \n\t\t\t\treturn state.value  \n\t\t\tend  \n  \n\t\t\tfunction handle:Set(value)  \n\t\t\t\tstate.value = value  \n  \n\t\t\t\tpcall(function()  \n\t\t\t\t\tui:Set(flag, value)  \n\t\t\t\tend)  \n\t\t\tend  \n  \n\t\t\thandle.GetValue = handle.Get  \n\t\t\thandle.GetText = handle.Get  \n\t\t\thandle._controller = {  \n\t\t\t\tGetValue = function()  \n\t\t\t\t\treturn handle:Get()  \n\t\t\t\tend,  \n\t\t\t\tSetValue = function(value)  \n\t\t\t\t\treturn handle:Set(value)  \n\t\t\t\tend,  \n\t\t\t}  \n  \n\t\t\treturn handle  \n\t\tend  \n  \n\t\tfunction window:Toggle()  \n\t\t\tui:Toggle()  \n\t\tend  \n  \n\t\twindow.Open = window.Toggle  \n  \n\t\tfunction window:Notify(notifyOptions)  \n\t\t\tnotifyOptions = notifyOptions or {}  \n  \n\t\t\tui:Notify({  \n\t\t\t\tTitle = tostring(notifyOptions.Title or title),  \n\t\t\t\tContent = tostring(notifyOptions.Content or notifyOptions.Text or ""),  \n\t\t\t\tType = notifyOptions.Type or "Info",  \n\t\t\t\tDuration = notifyOptions.Duration or 4,  \n\t\t\t})  \n\t\tend  \n  \n\t\twindow.Unload = function()  \n\t\t\tui:Unload()  \n\t\tend  \n  \n\t\treturn window  \n\tend  \n  \n\t-- The hub calls this without self: pcall(Chilli.Notify, title, content, 5).  \n\tChilli.Notify = function(title, content, duration)  \n\t\tif not active then  \n\t\t\treturn  \n\t\tend  \n  \n\t\tactive:Notify({  \n\t\t\tTitle = tostring(title or "Scarlet Hub"),  \n\t\t\tContent = tostring(content or ""),  \n\t\t\tDuration = tonumber(duration) or 4,  \n\t\t})  \n\tend  \n  \n\tfunction Chilli:Finalize(o)  \n\t\to = o or {}  \n  \n\t\tif not active then  \n\t\t\treturn  \n\t\tend  \n  \n\t\t-- ShowMainTab asked Chilli to reveal the hub on load. Virex reveals its  \n\t\t-- window itself once the loading animation finishes, so the argument is  \n\t\t-- accepted and nothing else is needed here.  \n\t\tpcall(function()  \n\t\t\tactive:Notify({  \n\t\t\t\tTitle = "Loaded",  \n\t\t\t\tContent = "Press the menu key or click the tab to open the hub.",  \n\t\t\t\tType = "Success",  \n\t\t\t\tDuration = 4,  \n\t\t\t})  \n\t\tend)  \n\tend  \n  \n\tfunction Chilli:Unload()  \n\t\tif active then  \n\t\t\tactive:Unload()  \n\t\tend  \n\tend  \n  \n\treturn Chilli  \nend  \n  \nreturn makeChilli  \n  \n', loadstring or load

local function compile(source, label)
    local chunk, err = compileSource(source, label)

    assert(type(chunk) == 'function', label .. ' failed to compile: ' .. tostring(err))

    return chunk
end

local makeChilli = compile(CHILLI_SHIM_SOURCE, 'chilli_virex_shim.lua')()

assert(type(makeChilli) == 'function', 'chilli_virex_shim.lua did not return makeChilli.')

local v, Players, ReplicatedStorage, UserInputService, RunService, TweenService, Stats, Debris, CoreGui, HttpService, Workspace = makeChilli(kit), cloneref(game:GetService'Players'), cloneref(game:GetService'ReplicatedStorage'), cloneref(game:GetService'UserInputService'), cloneref(game:GetService'RunService'), cloneref(game:GetService'TweenService'), cloneref(game:GetService'Stats'), cloneref(game:GetService'Debris'), cloneref(game:GetService'CoreGui'), cloneref(game:GetService'HttpService'), cloneref(game:GetService'Workspace')
local LocalPlayer = Players.LocalPlayer

LocalPlayer:GetMouse()

if not LocalPlayer.Character then
    LocalPlayer.CharacterAdded:Wait()
end

local Alive, Runtime = Workspace:FindFirstChild'Alive' or Workspace:WaitForChild'Alive', Workspace.Runtime

local function detectMobile()
    local touch, mouse, keyboard = UserInputService.TouchEnabled, UserInputService.MouseEnabled, UserInputService.KeyboardEnabled

    if touch and not keyboard then
        return true
    end
    if touch and not mouse then
        return true
    end

    return false
end

local previousNotificationWatcher = rawget(_G, 'Scarlet HubOldNotificationWatchStop')

if type(previousNotificationWatcher) == 'function' then
    pcall(previousNotificationWatcher)
end

local legacyNotificationConnections, playerGui = {}, LocalPlayer and LocalPlayer:FindFirstChildOfClass'PlayerGui'

for _, holder in ipairs{CoreGui, playerGui}do
    if holder then
        for _, oldName in ipairs{
            'VIREX_Notifications',
            'Scarlet Hub_Notifications',
        }do
            local stale = holder:FindFirstChild(oldName)

            if stale then
                pcall(function()
                    stale:Destroy()
                end)
            end
        end

        local connection = holder.ChildAdded:Connect(function(child)
            if child.Name == 'VIREX_Notifications' then
                task.defer(function()
                    if child and child.Parent then
                        pcall(function()
                            child:Destroy()
                        end)
                    end
                end)
            end
        end)

        table.insert(legacyNotificationConnections, connection)
    end
end

local function stopOldNotificationWatch()
    for _, connection in ipairs(legacyNotificationConnections)do
        pcall(function()
            connection:Disconnect()
        end)
    end

    table.clear(legacyNotificationConnections)

    if rawget(_G, 'Scarlet HubOldNotificationWatchStop') == stopOldNotificationWatch then
        _G.Scarlet HubOldNotificationWatchStop = nil
    end
end

_G.Scarlet HubOldNotificationWatchStop = stopOldNotificationWatch

local function Notify(title, content, duration)
    duration = duration or 2

    task.spawn(function()
        pcall(function()
            local playerGui, parent = LocalPlayer and LocalPlayer:FindFirstChildOfClass'PlayerGui', CoreGui

            if not parent then
                parent = playerGui
            end
            if not parent then
                return
            end

            local gui = parent:FindFirstChild'Scarlet Hub_Notifications'

            if not gui then
                gui = Instance.new'ScreenGui'
                gui.Name = 'Scarlet Hub_Notifications'
                gui.ResetOnSpawn = false
                gui.IgnoreGuiInset = true
                gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                gui.Parent = parent
            end

            local holder = gui:FindFirstChild'Holder'

            if not holder then
                holder = Instance.new'Frame'
                holder.Name = 'Holder'
                holder.AnchorPoint = Vector2.new(1, 0)
                holder.Position = UDim2.new(1, -18, 0, 18)
                holder.Size = UDim2.fromOffset(286, 0)
                holder.BackgroundTransparency = 1
                holder.Parent = gui

                local layout = Instance.new'UIListLayout'

                layout.Padding = UDim.new(0, 8)
                layout.HorizontalAlignment = Enum.HorizontalAlignment.Right
                layout.VerticalAlignment = Enum.VerticalAlignment.Top
                layout.Parent = holder
            end

            local frame = Instance.new'Frame'

            frame.Name = 'Notification'
            frame.Size = UDim2.fromOffset(286, 62)
            frame.BackgroundColor3 = Color3.fromRGB(231, 236, 241)
            frame.BackgroundTransparency = 0.26
            frame.BorderSizePixel = 0
            frame.ClipsDescendants = true
            frame.Parent = holder

            local corner = Instance.new'UICorner'

            corner.CornerRadius = UDim.new(0, 12)
            corner.Parent = frame

            local gradient = Instance.new'UIGradient'

            gradient.Color = ColorSequence.new{
                ColorSequenceKeypoint.new(0, Color3.fromRGB(251, 252, 253)),
                ColorSequenceKeypoint.new(0.5, Color3.fromRGB(225, 231, 237)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(185, 196, 206)),
            }
            gradient.Rotation = 0
            gradient.Parent = frame

            local stroke = Instance.new'UIStroke'

            stroke.Color = Color3.fromRGB(254, 254, 255)
            stroke.Transparency = 0.13
            stroke.Thickness = 1
            stroke.Parent = frame

            local titleLabel = Instance.new'TextLabel'

            titleLabel.BackgroundTransparency = 1
            titleLabel.Position = UDim2.fromOffset(14, 10)
            titleLabel.Size = UDim2.new(1, -28, 0, 20)
            titleLabel.Font = Enum.Font.GothamBold
            titleLabel.Text = tostring(title)
            titleLabel.TextColor3 = Color3.fromRGB(34, 45, 57)
            titleLabel.TextSize = 14
            titleLabel.TextXAlignment = Enum.TextXAlignment.Left
            titleLabel.Parent = frame

            local contentLabel = Instance.new'TextLabel'

            contentLabel.BackgroundTransparency = 1
            contentLabel.Position = UDim2.fromOffset(14, 32)
            contentLabel.Size = UDim2.new(1, -28, 0, 30)
            contentLabel.Font = Enum.Font.Gotham
            contentLabel.Text = tostring(content)
            contentLabel.TextColor3 = Color3.fromRGB(72, 84, 97)
            contentLabel.TextSize = 12
            contentLabel.TextWrapped = true
            contentLabel.TextXAlignment = Enum.TextXAlignment.Left
            contentLabel.TextYAlignment = Enum.TextYAlignment.Top
            contentLabel.Parent = frame
            frame.Position = UDim2.new(1, 25, 0, 0)

            TweenService:Create(frame, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Position = UDim2.new(0, 0, 0, 0),
            }):Play()
            task.wait(duration)

            local out = TweenService:Create(frame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
                Position = UDim2.new(1, 25, 0, 0),
                BackgroundTransparency = 1,
            })

            out:Play()
            out.Completed:Wait()
            frame:Destroy()
        end)
    end)
end

local System = {
    __properties = {
        __autoparry_enabled = false,
        __triggerbot_enabled = false,
        __manual_spam_enabled = false,
        __auto_spam_enabled = false,
        __play_animation = false,
        __accuracy = 50,
        __divisor_multiplier = 1.1,
        __parried = false,
        __training_parried = false,
        __spam_threshold = 1.5,
        __parries = 0,
        __parry_key = nil,
        __grab_animation = nil,
        __tornado_time = tick(),
        __first_parry_done = false,
        __connections = {},
        __reverted_remotes = {},
        __spam_accumulator = 0,
        __spam_rate = 340,
        __infinity_active = false,
        __deathslash_active = false,
        __timehole_active = false,
        __slashesoffury_active = false,
        __slashesoffury_count = 0,
        __is_mobile = detectMobile(),
        __mobile_guis = {},
        __randomized_accuracy_enabled = false,
        __speed_display_enabled = false,
        __auto_jump_enabled = false,
        __ball_speed = 0,
        __peak_ball_speed = 0,
        __headless_enabled = false,
        __korblox_enabled = false,
        __thunder_dash_enabled = false,
    },
    __config = {
        __detections = {
            __infinity = false,
            __deathslash = false,
            __timehole = false,
            __slashesoffury = false,
            __phantom = false,
        },
    },
    __triggerbot = {
        __enabled = false,
        __is_parrying = false,
        __parries = 0,
        __max_parries = 10000,
        __parry_delay = 0.05,
    },
}

local function update_divisor()
    System.__properties.__divisor_multiplier = 0.7 + (System.__properties.__accuracy - 1) * (9.09090909090909E-3)
end
local function update_randomized_accuracy()
    if not System.__properties.__randomized_accuracy_enabled then
        return
    end

    local ping_str = Stats.Network.ServerStatsItem['Data Ping']:GetValueString()
    local ping, new_accuracy = tonumber(ping_str:match'%d+') or 0

    if ping >= 90 then
        new_accuracy = 4
    elseif ping <= 50 then
        new_accuracy = math.random(70, 100)
    else
        new_accuracy = System.__properties.__accuracy
    end
    if new_accuracy then
        System.__properties.__accuracy = new_accuracy

        update_divisor()
    end
end

task.spawn(function()
    while task.wait(1) do
        if System.__properties.__randomized_accuracy_enabled then
            update_randomized_accuracy()
        end
    end
end)

local replicated_storage, workspace, _tokenFound, _token = cloneref(game:GetService'ReplicatedStorage'), cloneref(game:GetService'Workspace'), false

for _, Function in getgc(true)do
    if type(Function) ~= 'function' or not debug.info(Function, 's'):find('PRY', 1, true) then
        continue
    end

    for _, value in debug.getupvalues(Function)do
        if type(value) == 'function' then
            _token = value
            _tokenFound = true

            break
        end
    end

    if _token then
        break
    end
end

if not _tokenFound then
    Notify('Scarlet Hub', 'Remote not found! Re-inject v\u{c3}  ch\u{e1}\u{ba}\u{a1}y l\u{e1}\u{ba}\u{a1}i.', 5)

    return
end

function _tokenize(_remote_uid)
    local time, key = tostring(math.floor(workspace:GetServerTimeNow() * 100)), _token(_remote_uid, 'TIME')
    local characters = table.create(#time)

    for index = 1, #time do
        characters[index] = string.char(bit32.bxor((string.byte(time, index) + index) % 256, string.byte(key, (index - 1) % #key + 1)))
    end

    return table.concat(characters)
end

local _reverted, _original, _captured, _capturedRemote, _capturedArgs = {}, {}

function _is_valid(args)
    if not args or #args < 8 then
        return false
    end

    return true
end
function _hook(remote)
    if not remote then
        return
    end
    if _reverted[remote] then
        return
    end
    if _original[getrawmetatable(remote)] then
        return
    end

    _original[getrawmetatable(remote)] = true

    local _meta = getrawmetatable(remote)

    setreadonly(_meta, false)

    local _old = _meta.__index

    _meta.__index = function(self, key)
        if (key == 'FireServer' and self:IsA'RemoteEvent') or (key == 'InvokeServer' and self:IsA'RemoteFunction') then
            return function(_, ...)
                local _arguments = {...}

                if _is_valid(_arguments) then
                    if not _reverted[self] then
                        _reverted[self] = _arguments
                        _captured = {
                            remote = self,
                            args = _arguments,
                        }
                        _capturedRemote = self
                        _capturedArgs = _arguments
                    end
                end

                return _old(self, key)(_, unpack(_arguments))
            end
        end

        return _old(self, key)
    end

    setreadonly(_meta, true)
end

for _iterator, _remote in pairs(replicated_storage:GetDescendants())do
    if _remote:IsA'RemoteEvent' or _remote:IsA'RemoteFunction' then
        _hook(_remote)
    end
end

task.wait(5)
task.spawn(function()
    while not _capturedRemote do
        task.wait(1)
    end

    if _capturedRemote then
        Notify('Scarlet Hub', 'Anti-cheat Bypassed', 3)
    end
end)

local function fireParryRemote(curveCF)
    if not _capturedRemote or not _capturedArgs then
        return false
    end

    local cam = Workspace.CurrentCamera

    if not cam then
        return false
    end

    local is_mobile, aim_target = System.__properties.__is_mobile

    if is_mobile then
        local vp = cam.ViewportSize

        aim_target = {
            math.floor(vp.X / 2),
            math.floor(vp.Y / 2),
        }
    else
        local ok, mouse = pcall(function()
            return UserInputService:GetMouseLocation()
        end)

        if ok and mouse then
            aim_target = {
                math.floor(mouse.X),
                math.floor(mouse.Y),
            }
        else
            local vp = cam.ViewportSize

            aim_target = {
                math.floor(vp.X / 2),
                math.floor(vp.Y / 2),
            }
        end
    end

    local event_data = {}

    if Alive then
        for _, entity in pairs(Alive:GetChildren())do
            if entity.PrimaryPart then
                local ok, sp = pcall(function()
                    return cam:WorldToScreenPoint(entity.PrimaryPart.Position)
                end)

                if ok then
                    event_data[entity.Name] = sp
                end
            end
        end
    end

    local packet = {
        _capturedArgs[1],
        _capturedArgs[2],
        _tokenize(_capturedArgs[2]),
        0.5,
        curveCF or cam.CFrame,
        event_data,
        aim_target,
        false,
    }
    local ok = pcall(function()
        if _capturedRemote:IsA'RemoteEvent' then
            _capturedRemote:FireServer(unpack(packet))
        elseif _capturedRemote:IsA'RemoteFunction' then
            _capturedRemote:InvokeServer(unpack(packet))
        end
    end)

    return ok
end

System.animation = {}

local SwordAPI, LastPlayedd, Sword_CP, Sword_Spped, AnimFix_Cache, Grab_Parry = ReplicatedStorage:WaitForChild'Shared':WaitForChild'SwordAPI', 0, false, 1, {}

local function GetParryAnimation(swordName)
    if not swordName or swordName == '' then
        return SwordAPI.Collection.Default:FindFirstChild'GrabParry'
    end
    if AnimFix_Cache[swordName] then
        return AnimFix_Cache[swordName]
    end

    local ok, swordData = pcall(function()
        return ReplicatedStorage.Shared.ReplicatedInstances.Swords.GetSword:Invoke(swordName)
    end)

    if not ok or not swordData or type(swordData) ~= 'table' or not swordData.AnimationType then
        AnimFix_Cache[swordName] = SwordAPI.Collection.Default:FindFirstChild'GrabParry'

        return AnimFix_Cache[swordName]
    end

    for _, obj in pairs(SwordAPI.Collection:GetChildren())do
        if obj.Name == swordData.AnimationType then
            local anim = obj:FindFirstChild'GrabParry' or obj:FindFirstChild'Grab'

            if anim then
                AnimFix_Cache[swordName] = anim

                return anim
            end
        end
    end

    AnimFix_Cache[swordName] = SwordAPI.Collection.Default:FindFirstChild'GrabParry'

    return AnimFix_Cache[swordName]
end
local function GrabParryPlay(track)
    if not track then
        return
    end

    pcall(function()
        track:Play(track:GetAttribute'PlayFadeTime' or 0, track:GetAttribute'PlayWeight' or 1, track:GetAttribute'PlaySpeed' or 1)
    end)
end
local function GrabParryStop(track)
    if not track then
        return
    end

    pcall(function()
        track:Stop(track:GetAttribute'StopFadeTime' or 0.1)
    end)
end

function System.animation.play_grab_parry()
    if not System.__properties.__play_animation then
        return
    end
    if not ((os.clock() - LastPlayedd) >= (Sword_Spped - 0.8) or Sword_CP) then
        return
    end

    LastPlayedd = os.clock()
    Sword_CP = false

    local char = LocalPlayer.Character

    if not char then
        return
    end

    local humanoid = char:FindFirstChildOfClass'Humanoid'

    if not humanoid then
        return
    end

    local currentSword

    if getgenv().skinChanger then
        currentSword = (getgenv().swordAnimations ~= '' and getgenv().swordAnimations) or (getgenv().swordModel ~= '' and getgenv().swordModel) or char:GetAttribute'CurrentlyEquippedSword'
    else
        currentSword = char:GetAttribute'CurrentlyEquippedSword'
    end

    local animation = GetParryAnimation(currentSword)

    if not animation then
        return
    end

    for _, track in pairs(humanoid.Animator:GetPlayingAnimationTracks())do
        if track.Name == 'GrabParry' or track.Name == 'Grab' then
            track.TimePosition = 0

            GrabParryStop(track)
        elseif track.Name == 'SuccessParry' or track.Name == 'Success' then
            GrabParryStop(track)
        end
    end

    Grab_Parry = humanoid.Animator:LoadAnimation(animation)

    GrabParryPlay(Grab_Parry)
end

pcall(function()
    ReplicatedStorage.Remotes.ParrySuccessAll.OnClientEvent:Connect(function()
        Sword_CP = true

        local char = LocalPlayer.Character

        if not char then
            return
        end

        local humanoid = char:FindFirstChildOfClass'Humanoid'

        if not humanoid then
            return
        end

        for _, track in pairs(humanoid.Animator:GetPlayingAnimationTracks())do
            if track.Name == 'GrabParry' or track.Name == 'Grab' then
                GrabParryStop(track)
            end
        end
    end)
end)

System.ball = {}

function System.ball.get()
    local balls = Workspace:FindFirstChild'Balls'

    if not balls then
        return nil
    end

    for _, ball in pairs(balls:GetChildren())do
        if ball:GetAttribute'realBall' then
            ball.CanCollide = false

            return ball
        end
    end

    return nil
end
function System.ball.get_all()
    local balls_table, balls = {}, Workspace:FindFirstChild'Balls'

    if not balls then
        return balls_table
    end

    for _, ball in pairs(balls:GetChildren())do
        if ball:GetAttribute'realBall' then
            ball.CanCollide = false

            table.insert(balls_table, ball)
        end
    end

    return balls_table
end

System.player = {}

local last_closest_check, Closest_Entity = 0

function System.player.get_closest()
    local now = tick()

    if now - last_closest_check < 0.1 then
        return Closest_Entity
    end

    last_closest_check = now

    local max_distance, closest_entity = math.huge

    if not Alive then
        return nil
    end

    for _, entity in pairs(Alive:GetChildren())do
        if entity ~= LocalPlayer.Character and entity.PrimaryPart then
            local distance = LocalPlayer:DistanceFromCharacter(entity.PrimaryPart.Position)

            if distance < max_distance then
                max_distance = distance
                closest_entity = entity
            end
        end
    end

    Closest_Entity = closest_entity

    return closest_entity
end

local CURVE_NAMES, Selected_Parry_Type, CurveType = {
    'Camera',
    'Random',
    'Accelerated',
    'Backwards',
    'Slow',
    'High',
    'Normal',
    'Speed',
    'Down',
    'Left',
    'Right',
}, 'Camera', 'Camera'

System.curve = {}

function System.curve.get_cframe()
    local Camera, root = Workspace.CurrentCamera, LocalPlayer.Character and LocalPlayer.Character:FindFirstChild'HumanoidRootPart'
    local root_pos, targetPart = root and root.Position or Camera.CFrame.Position

    do
        local bestDist, mouseLoc = math.huge, not System.__properties.__is_mobile and UserInputService:GetMouseLocation() or nil

        if Alive then
            for _, v in pairs(Alive:GetChildren())do
                if v ~= LocalPlayer.Character and v.PrimaryPart then
                    local screenPos, onScreen = Camera:WorldToScreenPoint(v.PrimaryPart.Position)

                    if onScreen then
                        local dist

                        if mouseLoc then
                            dist = (Vector2.new(screenPos.X, screenPos.Y) - mouseLoc).Magnitude
                        else
                            local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

                            dist = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
                        end
                        if dist < bestDist then
                            bestDist = dist
                            targetPart = v.PrimaryPart
                        end
                    end
                end
            end
        end
    end

    local target_pos, Parry_Type, cf = targetPart and targetPart.Position or (root_pos + Camera.CFrame.LookVector * 100), Selected_Parry_Type

    if Parry_Type == 'Camera' then
        cf = Camera.CFrame
    elseif Parry_Type == 'Random' then
        local direction, attempts, random_offset = (target_pos - root_pos).Unit, 0

        repeat
            random_offset = Vector3.new(math.random(-4E3, 4000), math.random(-4E3, 4000), math.random(
-4E3, 4000))

            local curve_dir = (target_pos + random_offset - root_pos).Unit
            local dot = direction:Dot(curve_dir)

            attempts = attempts + 1
        until dot < 0.95 or attempts > 10

        cf = CFrame.new(root_pos, target_pos + random_offset)
    elseif Parry_Type == 'Accelerated' then
        cf = CFrame.new(root_pos, target_pos + Vector3.new(0, 5, 0))
    elseif Parry_Type == 'Backwards' then
        local direction = (root_pos - target_pos).Unit
        local backwards_pos = root_pos + direction * 10000 + Vector3.new(0, 1000, 0)

        cf = CFrame.new(Camera.CFrame.Position, backwards_pos)
    elseif Parry_Type == 'Slow' then
        cf = CFrame.new(root_pos, target_pos + Vector3.new(0, -9E18, 0))
    elseif Parry_Type == 'High' then
        cf = CFrame.new(root_pos, target_pos + Vector3.new(0, 9e18, 0))
    elseif Parry_Type == 'Normal' then
        cf = CFrame.new(root_pos, root_pos + (root and root.CFrame.LookVector or Camera.CFrame.LookVector))
    elseif Parry_Type == 'Speed' then
        cf = CFrame.new(Camera.CFrame.Position, Camera.CFrame.Position + Camera.CFrame.UpVector * 5)
    elseif Parry_Type == 'Down' then
        cf = CFrame.new(Camera.CFrame.Position, Camera.CFrame.Position + Camera.CFrame.UpVector * 
-9E9)
    elseif Parry_Type == 'Left' then
        cf = CFrame.new(Camera.CFrame.Position, Camera.CFrame.Position - Camera.CFrame.RightVector * 9e9)
    elseif Parry_Type == 'Right' then
        cf = CFrame.new(Camera.CFrame.Position, Camera.CFrame.Position + Camera.CFrame.RightVector * 9e9)
    else
        cf = Camera.CFrame
    end

    return cf
end

System.parry = {}

function System.parry.execute()
    if System.__properties.__parries > 10000 or not LocalPlayer.Character then
        return
    end
    if not fireParryRemote(System.curve.get_cframe()) then
        return false
    end
    if System.__properties.__parries > 10000 then
        return false
    end

    System.__properties.__parries = System.__properties.__parries + 1

    task.delay(0.5, function()
        if System.__properties.__parries > 0 then
            System.__properties.__parries = System.__properties.__parries - 1
        end
    end)

    return true
end
function System.parry.keypress()
    if System.__properties.__parries > 10000 or not LocalPlayer.Character then
        return
    end
    if not fireParryRemote(System.curve.get_cframe()) then
        return false
    end
    if System.__properties.__parries > 10000 then
        return false
    end

    System.__properties.__parries = System.__properties.__parries + 1

    task.delay(0.5, function()
        if System.__properties.__parries > 0 then
            System.__properties.__parries = System.__properties.__parries - 1
        end
    end)

    return true
end
function System.parry.execute_action()
    local sent = System.parry.execute()

    if sent and System.__properties.__play_animation then
        System.animation.play_grab_parry()
    end

    return sent
end

local function linear_predict(a, b, t)
    return a + (b - a) * t
end

System.detection = {
    __ball_properties = {
        __aerodynamic_time = tick(),
        __last_warping = tick(),
        __lerp_radians = 0,
        __curving = tick(),
    },
}

function System.detection.is_curved(selectedBall)
    local sharedProps, ball = System.detection.__ball_properties, selectedBall or System.ball.get()

    if not ball then
        return false
    end

    System.detection.states = System.detection.states or setmetatable({}, {
        __mode = 'k',
    })

    local props = System.detection.states[ball]

    if not props then
        props = {
            __last_warping = 0,
            __lerp_radians = 0,
            __curving = 0,
        }
        System.detection.states[ball] = props
    end

    props.__curving = sharedProps.__curving

    local zoomies = ball:FindFirstChild'zoomies'

    if not zoomies then
        return false
    end

    local velocity = zoomies.VectorVelocity
    local speed = velocity.Magnitude

    if speed < 1 then
        return false
    end

    local ball_dir, char = velocity.Unit, LocalPlayer.Character

    if not char or not char.PrimaryPart then
        return false
    end

    local pos = char.PrimaryPart.Position
    local offset = pos - ball.Position

    if offset.Magnitude < 0.001 then
        return false
    end

    local direction = offset.Unit
    local dot, ping, distance = direction:Dot(ball_dir), Stats.Network.ServerStatsItem['Data Ping']:GetValue() / 1000, (pos - ball.Position).Magnitude
    local reach_time, dot_threshold, speed_threshold = distance / speed - ping, math.clamp(0.55 - (ping * 0.75), 
-1, 0.45), math.min(speed / 100, 45)
    local ball_distance_threshold, clamped_dot = 15 - math.min(distance / 1000, 15) + speed_threshold, math.clamp(dot, 
-1, 1)
    local radians = math.asin(clamped_dot)

    props.__lerp_radians = linear_predict(props.__lerp_radians, radians, 0.85)

    if props.__lerp_radians < 0.016 then
        props.__last_warping = tick()
    end
    if distance < (ball_distance_threshold * 0.85) then
        return false
    end
    if (tick() - props.__last_warping) < (reach_time / 1.4) then
        return true
    end
    if (tick() - props.__curving) < (reach_time / 1.1) then
        return true
    end

    return dot < dot_threshold
end

ReplicatedStorage.Remotes.DeathBall.OnClientEvent:Connect(function(c, d)
    System.__properties.__deathslash_active = d or false
end)
ReplicatedStorage.Remotes.InfinityBall.OnClientEvent:Connect(function(a, b)
    System.__properties.__infinity_active = b or false
end)
ReplicatedStorage.Packages._Index['sleitnick_net@0.1.0'].net['RE/TimeHoleActivate'].OnClientEvent:Connect(function(
    ...
)
    local args = {...}
    local player = args[1]

    if player == LocalPlayer or player == LocalPlayer.Name or (player and player.Name == LocalPlayer.Name) then
        System.__properties.__timehole_active = true
    end
end)
ReplicatedStorage.Packages._Index['sleitnick_net@0.1.0'].net['RE/TimeHoleDeactivate'].OnClientEvent:Connect(function(
)
    System.__properties.__timehole_active = false
end)

local maxParryCount, parryDelay = 36, 0.05

ReplicatedStorage.Packages._Index['sleitnick_net@0.1.0'].net['RE/SlashesOfFuryActivate'].OnClientEvent:Connect(function(
    ...
)
    local args = {...}
    local player = args[1]

    if player == LocalPlayer or player == LocalPlayer.Name or (player and player.Name == LocalPlayer.Name) then
        System.__properties.__slashesoffury_active = true
        System.__properties.__slashesoffury_count = 0
    end
end)
ReplicatedStorage.Packages._Index['sleitnick_net@0.1.0'].net['RE/SlashesOfFuryEnd'].OnClientEvent:Connect(function(
)
    System.__properties.__slashesoffury_active = false
    System.__properties.__slashesoffury_count = 0
end)
ReplicatedStorage.Packages._Index['sleitnick_net@0.1.0'].net['RE/SlashesOfFuryParry'].OnClientEvent:Connect(function(
)
    System.__properties.__slashesoffury_count = System.__properties.__slashesoffury_count + 1
end)
ReplicatedStorage.Packages._Index['sleitnick_net@0.1.0'].net['RE/SlashesOfFuryCatch'].OnClientEvent:Connect(function(
)
    spawn(function()
        while System.__properties.__slashesoffury_active and System.__properties.__slashesoffury_count < maxParryCount do
            if System.__config.__detections.__slashesoffury then
                System.parry.execute()
                task.wait(parryDelay)
            else
                break
            end
        end
    end)
end)
Runtime.ChildAdded:Connect(function(Object)
    if System.__config.__detections.__phantom then
        if Object.Name == 'maxTransmission' or Object.Name == 'transmissionpart' then
            local Weld = Object:FindFirstChildWhichIsA'WeldConstraint'

            if Weld then
                local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()

                if Character and Weld.Part1 == Character.HumanoidRootPart then
                    local CurrentBall = System.ball.get()

                    Weld:Destroy()

                    if CurrentBall then
                        local FocusConnection

                        FocusConnection = RunService.RenderStepped:Connect(function(
                        )
                            local Highlighted = CurrentBall:GetAttribute'highlighted'

                            if Highlighted == true then
                                ReplicatedStorage.Remotes.AbilityButtonPress:Fire()

                                System.__properties.__parried = true

                                task.delay(1, function()
                                    System.__properties.__parried = false
                                end)
                            elseif Highlighted == false then
                                FocusConnection:Disconnect()
                            end
                        end)

                        task.delay(3, function()
                            if FocusConnection and FocusConnection.Connected then
                                FocusConnection:Disconnect()
                            end
                        end)
                    end
                end
            end
        end
    end
end)
ReplicatedStorage.Remotes.ParrySuccessAll.OnClientEvent:Connect(function(
    _,
    root
)
    if root.Parent and root.Parent ~= LocalPlayer.Character then
        if not Alive or root.Parent.Parent ~= Alive then
            return
        end
    end

    local closest, ball = System.player.get_closest(), System.ball.get()

    if not ball or not closest then
        return
    end

    local target_distance, distance, direction = (LocalPlayer.Character.PrimaryPart.Position - closest.PrimaryPart.Position).Magnitude, (LocalPlayer.Character.PrimaryPart.Position - ball.Position).Magnitude, (LocalPlayer.Character.PrimaryPart.Position - ball.Position).Unit
    local dot, curve_detected = direction:Dot(ball.AssemblyLinearVelocity.Unit), System.detection.is_curved()

    if target_distance < 15 and distance < 15 and dot > -0.25 then
        if curve_detected then
            System.parry.execute_action()
        end
    end
    if System.__properties.__grab_animation then
        System.__properties.__grab_animation:Stop()
    end
end)
ReplicatedStorage.Remotes.ParrySuccess.OnClientEvent:Connect(function()
    if not Alive or LocalPlayer.Character.Parent ~= Alive then
        return
    end
    if System.__properties.__grab_animation then
        System.__properties.__grab_animation:Stop()
    end
end)
ReplicatedStorage.Remotes.ParrySuccessAll.OnClientEvent:Connect(function(a, b)
    local Primary_Part, Ball = LocalPlayer.Character.PrimaryPart, System.ball.get()

    if not Ball then
        return
    end

    local Zoomies = Ball:FindFirstChild'zoomies'

    if not Zoomies then
        return
    end

    local Speed, Distance, Velocity = Zoomies.VectorVelocity.Magnitude, (LocalPlayer.Character.PrimaryPart.Position - Ball.Position).Magnitude, Zoomies.VectorVelocity
    local Ball_Direction, Direction = Velocity.Unit, (LocalPlayer.Character.PrimaryPart.Position - Ball.Position).Unit
    local Dot, Pings, Speed_Threshold = Direction:Dot(Ball_Direction), Stats.Network.ServerStatsItem['Data Ping']:GetValue(), math.min(Speed / 100, 40)
    local Reach_Time, Enough_Speed, Ball_Distance_Threshold = Distance / Speed - (Pings / 1000), Speed > 1, 15 - math.min(Distance / 1000, 15) + Speed_Threshold

    if Enough_Speed and Reach_Time > Pings / 10 then
        Ball_Distance_Threshold = math.max(Ball_Distance_Threshold - 15, 15)
    end
    if b ~= Primary_Part and Distance > Ball_Distance_Threshold then
        System.detection.__ball_properties.__curving = tick()
    end
end)

System.triggerbot = {}

local triggerbotCooldown = false

function System.triggerbot.trigger(ball)
    if triggerbotCooldown then
        return
    end
    if System.__triggerbot.__is_parrying then
        return
    end
    if System.__triggerbot.__parries > System.__triggerbot.__max_parries then
        return
    end
    if LocalPlayer.Character and LocalPlayer.Character.PrimaryPart and LocalPlayer.Character.PrimaryPart:FindFirstChild'SingularityCape' then
        return
    end

    triggerbotCooldown = true
    System.__triggerbot.__is_parrying = true
    System.__triggerbot.__parries = System.__triggerbot.__parries + 1

    System.parry.execute()

    if System.__properties.__play_animation then
        System.animation.play_grab_parry()
    end

    task.delay(0.2, function()
        triggerbotCooldown = false

        if System.__triggerbot.__parries > 0 then
            System.__triggerbot.__parries = System.__triggerbot.__parries - 1
        end
    end)
    task.spawn(function()
        local start_time = tick()

        repeat
            RunService.Heartbeat:Wait()
        until (tick() - start_time >= 0.15 or not System.__triggerbot.__is_parrying)

        System.__triggerbot.__is_parrying = false
    end)
end
function System.triggerbot.loop()
    if not System.__triggerbot.__enabled then
        return
    end
    if LocalPlayer.Character and LocalPlayer.Character.PrimaryPart and LocalPlayer.Character.PrimaryPart:FindFirstChild'SingularityCape' then
        return
    end

    local balls = Workspace:FindFirstChild'Balls'

    if not balls then
        return
    end

    for _, ball in pairs(balls:GetChildren())do
        if ball:IsA'BasePart' and ball:GetAttribute'target' == LocalPlayer.Name then
            System.triggerbot.trigger(ball)

            break
        end
    end
end
function System.triggerbot.enable(enabled)
    System.__triggerbot.__enabled = enabled

    if enabled then
        if not System.__properties.__connections.__triggerbot then
            System.__properties.__connections.__triggerbot = RunService.Heartbeat:Connect(System.triggerbot.loop)
        end
    else
        if System.__properties.__connections.__triggerbot then
            System.__properties.__connections.__triggerbot:Disconnect()

            System.__properties.__connections.__triggerbot = nil
        end

        System.__triggerbot.__is_parrying = false
        System.__triggerbot.__parries = 0
        triggerbotCooldown = false
    end
end

System.manual_spam = {}

local macroSpamActive, macroFrameFireCount, macroFrameTime, macroRealCPS, macroAnimFix, manualSpamThread = false, 0, 0, 0, true

function System.manual_spam.start()
    System.manual_spam.stop()

    System.__properties.__manual_spam_enabled = true
    macroSpamActive = true
    System.manual_spam.nextFire, System.manual_spam.nextAnimation = 0, 0
    macroRealCPS, macroFrameFireCount, macroFrameTime = 0, 0, 0
end
function System.manual_spam.stop()
    System.__properties.__manual_spam_enabled = false
    macroSpamActive = false
    manualSpamThread = nil
    macroRealCPS, macroFrameFireCount, macroFrameTime = 0, 0, 0
end

System.__properties.__connections.__manual_spam = RunService.Heartbeat:Connect(function(
    dt
)
    macroFrameTime = macroFrameTime + dt

    if macroSpamActive and LocalPlayer.Character and LocalPlayer.Character.PrimaryPart then
        local now = os.clock()

        if now >= (System.manual_spam.nextFire or 0) then
            System.manual_spam.nextFire = now + 1.6666666666666665E-2

            local sent

            if getgenv().ManualSpamMode == 'Keypress' then
                sent = System.parry.keypress()
            else
                sent = System.parry.execute()
            end
            if sent then
                macroFrameFireCount = macroFrameFireCount + 1

                if getgenv().ManualSpamAnimationFix and now >= (System.manual_spam.nextAnimation or 0) then
                    System.manual_spam.nextAnimation = now + 0.1

                    System.animation.play_grab_parry()
                end
            end
        end
    end
    if macroFrameTime >= 0.25 then
        macroRealCPS = macroSpamActive and math.floor(macroFrameFireCount / macroFrameTime + 0.5) or 0
        macroFrameFireCount, macroFrameTime = 0, 0
    end
end)
System.auto_spam = {}

function System.auto_spam.get_entity_properties(self)
    System.player.get_closest()

    if not Closest_Entity or not LocalPlayer.Character or not LocalPlayer.Character.PrimaryPart or not Closest_Entity.PrimaryPart then
        return false
    end

    local entity_velocity, entity_direction, entity_distance = Closest_Entity.PrimaryPart.AssemblyLinearVelocity, (LocalPlayer.Character.PrimaryPart.Position - Closest_Entity.PrimaryPart.Position).Unit, (LocalPlayer.Character.PrimaryPart.Position - Closest_Entity.PrimaryPart.Position).Magnitude

    return {
        Velocity = entity_velocity,
        Direction = entity_direction,
        Distance = entity_distance,
    }
end
function System.auto_spam.get_ball_properties(self)
    local ball = System.ball.get()

    if not ball or not LocalPlayer.Character or not LocalPlayer.Character.PrimaryPart then
        return false
    end

    local zoomies = ball:FindFirstChild'zoomies'
    local ball_velocity, ball_direction, ball_distance = zoomies and zoomies.VectorVelocity or ball.AssemblyLinearVelocity, (LocalPlayer.Character.PrimaryPart.Position - ball.Position).Unit, (LocalPlayer.Character.PrimaryPart.Position - ball.Position).Magnitude
    local ball_dot = ball_velocity.Magnitude > 0 and ball_direction:Dot(ball_velocity.Unit) or 0

    return {
        Velocity = ball_velocity,
        Direction = ball_direction,
        Distance = ball_distance,
        Dot = ball_dot,
    }
end
function System.auto_spam.spam_service(self)
    local ball, entity = System.ball.get(), System.player.get_closest()

    if not ball or not entity or not entity.PrimaryPart or not LocalPlayer.Character or not LocalPlayer.Character.PrimaryPart then
        return 0
    end

    local zoomies = ball:FindFirstChild'zoomies'
    local velocity = zoomies and zoomies.VectorVelocity or ball.AssemblyLinearVelocity
    local speed, direction = velocity.Magnitude, (LocalPlayer.Character.PrimaryPart.Position - ball.Position).Unit
    local dot, target_distance, maximum_spam_distance = speed > 0 and direction:Dot(velocity.Unit) or 0, LocalPlayer:DistanceFromCharacter(entity.PrimaryPart.Position), self.Ping + math.min(speed / 6, 255)

    if self.Entity_Properties.Distance > maximum_spam_distance or self.Ball_Properties.Distance > maximum_spam_distance or target_distance > maximum_spam_distance then
        return 0
    end

    local maximum_speed = 5 - math.min(speed / 5, 5)
    local maximum_dot = math.clamp(dot, -1, 0) * maximum_speed

    return maximum_spam_distance - maximum_dot
end
function System.auto_spam.start()
    if System.__properties.__connections.__auto_spam then
        System.__properties.__connections.__auto_spam:Disconnect()
    end

    System.__properties.__auto_spam_enabled = true
    System.auto_spam.nextFire, System.auto_spam.nextAnimation = 0, 0
    System.__properties.__connections.__auto_spam = RunService.PreSimulation:Connect(function(
    )
        if not System.__properties.__auto_spam_enabled then
            return
        end
        if os.clock() < (System.auto_spam.nextFire or 0) then
            return
        end

        local ball = System.ball.get()

        if not ball or System.__properties.__slashesoffury_active then
            return
        end

        local zoomies = ball:FindFirstChild'zoomies'

        if not zoomies then
            return
        end

        System.player.get_closest()

        local ball_properties, entity_properties = System.auto_spam:get_ball_properties(), System.auto_spam:get_entity_properties()

        if not ball_properties or not entity_properties or not Closest_Entity or not Closest_Entity.PrimaryPart then
            return
        end

        local ping = Stats.Network.ServerStatsItem['Data Ping']:GetValue()
        local ping_threshold = math.clamp(ping / 10, 1, 16)
        local spam_accuracy, target_distance, direction, ball_direction = System.auto_spam.spam_service{
            Ball_Properties = ball_properties,
            Entity_Properties = entity_properties,
            Ping = ping_threshold,
        }, LocalPlayer:DistanceFromCharacter(Closest_Entity.PrimaryPart.Position), (LocalPlayer.Character.PrimaryPart.Position - ball.Position).Unit, zoomies.VectorVelocity.Magnitude > 0 and zoomies.VectorVelocity.Unit or Vector3.zero
        local dot, distance, ball_target = ball_direction.Magnitude > 0 and direction:Dot(ball_direction) or 0, LocalPlayer:DistanceFromCharacter(ball.Position), ball:GetAttribute'target'

        if not ball_target or target_distance > spam_accuracy or distance > spam_accuracy then
            return
        end
        if LocalPlayer.Character:GetAttribute'Pulsed' then
            return
        end
        if ball_target == LocalPlayer.Name and target_distance > 30 and distance > 30 then
            return
        end
        if distance <= spam_accuracy and System.__properties.__parries > System.__properties.__spam_threshold then
            System.auto_spam.nextFire = os.clock() + 1.6666666666666665E-2

            if getgenv().AutoSpamMode == 'Keypress' then
                System.parry.keypress()
            else
                System.parry.execute()

                if getgenv().AutoSpamAnimationFix and os.clock() >= (System.auto_spam.nextAnimation or 0) then
                    System.auto_spam.nextAnimation = os.clock() + 0.1

                    System.animation.play_grab_parry()
                end
            end
        end
    end)
end
function System.auto_spam.stop()
    System.__properties.__auto_spam_enabled = false

    if System.__properties.__connections.__auto_spam then
        System.__properties.__connections.__auto_spam:Disconnect()

        System.__properties.__connections.__auto_spam = nil
    end
end

System.autoparry = {
    states = setmetatable({}, {
        __mode = 'k',
    }),
}

function System.autoparry.state(ball)
    local state, target = System.autoparry.states[ball], ball:GetAttribute'target'

    if not state then
        state = {
            target = target,
            readyAt = 0,
        }
        System.autoparry.states[ball] = state
    elseif state.target ~= target then
        state.target, state.readyAt = target, 0
    end

    return state
end
function System.autoparry.start()
    if System.__properties.__connections.__autoparry then
        System.__properties.__connections.__autoparry:Disconnect()
    end

    System.autoparry.states = setmetatable({}, {
        __mode = 'k',
    })
    System.__properties.__connections.__autoparry = RunService.PreSimulation:Connect(function(
    )
        if not System.__properties.__autoparry_enabled or not LocalPlayer.Character or not LocalPlayer.Character.PrimaryPart then
            return
        end
        if System.autoparry.character ~= LocalPlayer.Character then
            System.autoparry.character = LocalPlayer.Character
            System.autoparry.states = setmetatable({}, {
                __mode = 'k',
            })
        end

        local balls, training_ball = (System.ball.get_all())

        if Workspace:FindFirstChild'TrainingBalls' then
            for _, Instance in pairs(Workspace.TrainingBalls:GetChildren())do
                if Instance:GetAttribute'realBall' then
                    training_ball = Instance

                    break
                end
            end
        end

        for _, ball in pairs(balls)do
            if System.__triggerbot.__enabled then
                return
            end
            if getgenv().BallVelocityAbove800 then
                return
            end
            if not ball then
                continue
            end

            local zoomies = ball:FindFirstChild'zoomies'

            if not zoomies then
                continue
            end

            local state = System.autoparry.state(ball)

            if os.clock() < state.readyAt then
                continue
            end

            local ball_target, velocity, distance, ping = ball:GetAttribute'target', zoomies.VectorVelocity, (LocalPlayer.Character.PrimaryPart.Position - ball.Position).Magnitude, Stats.Network.ServerStatsItem['Data Ping']:GetValue() / 10
            local ping_threshold, speed = math.clamp(ping / 10, 5, 17), velocity.Magnitude
            local capped_speed_diff = math.min(math.max(speed - 9.5, 0), 650)
            local speed_divisor = (2.4 + capped_speed_diff * 0.002) * System.__properties.__divisor_multiplier
            local parry_accuracy, curved = ping_threshold + math.max(speed / speed_divisor, 9.5), System.detection.is_curved(ball)

            if ball:FindFirstChild'AeroDynamicSlashVFX' then
                ball.AeroDynamicSlashVFX:Destroy()

                System.__properties.__tornado_time = tick()
            end
            if Runtime:FindFirstChild'Tornado' then
                if (tick() - System.__properties.__tornado_time) < (Runtime.Tornado:GetAttribute'TornadoTime' or 1) + 0.314159 then
                    continue
                end
            end
            if ball_target == LocalPlayer.Name and curved then
                continue
            end
            if ball:FindFirstChild'ComboCounter' then
                continue
            end
            if LocalPlayer.Character.PrimaryPart:FindFirstChild'SingularityCape' then
                continue
            end
            if System.__config.__detections.__infinity and System.__properties.__infinity_active then
                continue
            end
            if System.__config.__detections.__deathslash and System.__properties.__deathslash_active then
                continue
            end
            if System.__config.__detections.__timehole and System.__properties.__timehole_active then
                continue
            end
            if System.__config.__detections.__slashesoffury and System.__properties.__slashesoffury_active then
                continue
            end
            if ball_target == LocalPlayer.Name and distance <= parry_accuracy then
                if getgenv().AutoAbility then
                    local playerGui = LocalPlayer:FindFirstChildOfClass'PlayerGui'
                    local hotbar = playerGui and playerGui:FindFirstChild'Hotbar'
                    local ability = hotbar and hotbar:FindFirstChild'Ability'
                    local AbilityCD = ability and ability:FindFirstChild'UIGradient'

                    if AbilityCD and AbilityCD.Offset.Y == 0.5 then
                        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild'Abilities' then
                            local abilities = LocalPlayer.Character.Abilities

                            if (abilities:FindFirstChild'Raging Deflection' and abilities['Raging Deflection'].Enabled) or (abilities:FindFirstChild'Rapture' and abilities.Rapture.Enabled) or (abilities:FindFirstChild'Calming Deflection' and abilities['Calming Deflection'].Enabled) or (abilities:FindFirstChild'Aerodynamic Slash' and abilities['Aerodynamic Slash'].Enabled) or (abilities:FindFirstChild'Fracture' and abilities.Fracture.Enabled) or (abilities:FindFirstChild'Death Slash' and abilities['Death Slash'].Enabled) then
                                ReplicatedStorage.Remotes.AbilityButtonPress:Fire()

                                state.readyAt = os.clock() + 2.432

                                local character = LocalPlayer.Character

                                task.delay(2.432, function()
                                    if not System.__properties.__autoparry_enabled or LocalPlayer.Character ~= character then
                                        return
                                    end

                                    local remotes = ReplicatedStorage:FindFirstChild'Remotes'
                                    local activation = remotes and remotes:FindFirstChild'DeathSlashShootActivation'

                                    if activation then
                                        activation:FireServer(true)
                                    end
                                end)

                                continue
                            end
                        end
                    end
                end
            end
            if ball_target == LocalPlayer.Name and distance <= parry_accuracy then
                local sent

                if getgenv().AutoParryMode == 'Keypress' then
                    sent = System.parry.keypress()
                else
                    sent = System.parry.execute_action()
                end
                if sent then
                    state.readyAt = os.clock() + 1
                end
            end
        end

        if training_ball then
            local zoomies = training_ball:FindFirstChild'zoomies'

            if zoomies then
                local state = System.autoparry.state(training_ball)

                if os.clock() >= state.readyAt then
                    local ball_target, velocity, distance = training_ball:GetAttribute'target', zoomies.VectorVelocity, LocalPlayer:DistanceFromCharacter(training_ball.Position)
                    local speed, ping = velocity.Magnitude, Stats.Network.ServerStatsItem['Data Ping']:GetValue() / 10
                    local ping_threshold, capped_speed_diff = math.clamp(ping / 10, 5, 17), math.min(math.max(speed - 9.5, 0), 650)
                    local speed_divisor = (2.4 + capped_speed_diff * 0.002) * System.__properties.__divisor_multiplier
                    local parry_accuracy = ping_threshold + math.max(speed / speed_divisor, 9.5)

                    if ball_target == LocalPlayer.Name and distance <= parry_accuracy then
                        local sent

                        if getgenv().AutoParryMode == 'Keypress' then
                            sent = System.parry.keypress()
                        else
                            sent = System.parry.execute_action()
                        end
                        if sent then
                            state.readyAt = os.clock() + 1
                        end
                    end
                end
            end
        end
    end)
end
function System.autoparry.stop()
    if System.__properties.__connections.__autoparry then
        System.__properties.__connections.__autoparry:Disconnect()

        System.__properties.__connections.__autoparry = nil
    end
end

local ManualSpamGui, TriggerGui, CurveGui, KeyboardGui, KeyboardCapture, ManualSpamConnections, TriggerConnections, CurveConnections, KeyboardConnections, KeyboardCaptureConsumed, KeyboardSettings = nil, nil, nil, nil, nil, {}, {}, {}, {}, false, {
    AutoParry = Enum.KeyCode.T,
    AutoSpam = Enum.KeyCode.V,
    ManualSpam = Enum.KeyCode.F,
    ManualSpamMode = 'Hold to Spam',
}

local function keyName(keyCode)
    return keyCode == Enum.KeyCode.Unknown and 'None' or keyCode.Name
end
local function isKeyboardInput(input)
    return input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode ~= Enum.KeyCode.Unknown
end
local function stopManualKeyboardSpam()
    if KeyboardSettings.ManualSpamMode == 'Hold to Spam' and System.__properties.__manual_spam_enabled then
        _G.manualSpamEnabled = false

        if _G.VIREX then
            _G.VIREX.manualSpamEnabled = false
        end

        System.manual_spam.stop()

        macroSpamActive = false
    end
end
local function toggleManualKeyboardSpam()
    local state = not System.__properties.__manual_spam_enabled

    _G.manualSpamEnabled = state
    _G.VIREX = _G.VIREX or {}
    _G.VIREX.manualSpamEnabled = state
    System.__properties.__manual_spam_enabled = state
    macroSpamActive = state

    if state then
        System.manual_spam.start()
    else
        System.manual_spam.stop()
    end
end
local function SetKeyboardKey(name, keyCode)
    KeyboardSettings[name] = keyCode
end

local DisconnectConnections

local function CreateKeyboardUI()
    if KeyboardGui and KeyboardGui.Parent then
        KeyboardGui.Enabled = true

        return
    end

    local gui = Instance.new'ScreenGui'

    gui.Name = 'VIREX_KeyboardUI'
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent = CoreGui
    KeyboardGui = gui

    local Main = Instance.new'Frame'

    Main.Name = 'Keyboard'
    Main.Size = UDim2.fromOffset(260, 126)
    Main.Position = UDim2.new(0.5, -130, 0.5, -63)
    Main.BackgroundColor3 = Color3.fromRGB(228, 234, 239)
    Main.BackgroundTransparency = 0.28
    Main.BorderSizePixel = 0
    Main.Active = true
    Main.ZIndex = 2500
    Main.Parent = gui

    local Corner = Instance.new'UICorner'

    Corner.CornerRadius = UDim.new(0, 13)
    Corner.Parent = Main

    local Stroke = Instance.new'UIStroke'

    Stroke.Thickness = 1.5
    Stroke.Color = Color3.fromRGB(255, 255, 255)
    Stroke.Transparency = 0.25
    Stroke.Parent = Main

    local Title = Instance.new'TextLabel'

    Title.Size = UDim2.new(1, -20, 0, 32)
    Title.Position = UDim2.fromOffset(10, 5)
    Title.BackgroundTransparency = 1
    Title.Text = 'Keyboard'
    Title.TextColor3 = Color3.fromRGB(37, 49, 61)
    Title.TextSize = 15
    Title.Font = Enum.Font.GothamBold
    Title.TextXAlignment = Enum.TextXAlignment.Center
    Title.ZIndex = 2502
    Title.Parent = Main

    local Divider = Instance.new'Frame'

    Divider.Size = UDim2.new(1, 0, 0, 1)
    Divider.Position = UDim2.fromOffset(0, 40)
    Divider.BackgroundColor3 = Color3.fromRGB(169, 181, 192)
    Divider.BorderSizePixel = 0
    Divider.ZIndex = 2501
    Divider.Parent = Main

    local Rows = Instance.new'Frame'

    Rows.Size = UDim2.new(1, -20, 0, 76)
    Rows.Position = UDim2.fromOffset(10, 47)
    Rows.BackgroundTransparency = 1
    Rows.ZIndex = 2502
    Rows.Parent = Main

    local layout = Instance.new'UIListLayout'

    layout.Padding = UDim.new(0, 4)
    layout.FillDirection = Enum.FillDirection.Vertical
    layout.Parent = Rows

    local modeOpen, modePanel = false, Instance.new'Frame'

    modePanel.Size = UDim2.new(1, -20, 0, 46)
    modePanel.Position = UDim2.fromOffset(10, 123)
    modePanel.BackgroundColor3 = Color3.fromRGB(225, 231, 237)
    modePanel.BorderSizePixel = 0
    modePanel.Visible = false
    modePanel.ZIndex = 2510
    modePanel.Parent = Main

    local modeCorner = Instance.new'UICorner'

    modeCorner.CornerRadius = UDim.new(0, 9)
    modeCorner.Parent = modePanel

    local modeStroke = Instance.new'UIStroke'

    modeStroke.Thickness = 1
    modeStroke.Color = Color3.fromRGB(240, 244, 247)
    modeStroke.Parent = modePanel

    local function makeButton(parent, textValue, widthScale, xScale)
        local button = Instance.new'TextButton'

        button.Size = UDim2.new(widthScale, -4, 1, 0)
        button.Position = UDim2.new(xScale, 2, 0, 0)
        button.BackgroundColor3 = Color3.fromRGB(205, 215, 224)
        button.BorderSizePixel = 0
        button.Text = textValue
        button.TextColor3 = Color3.fromRGB(37, 49, 61)
        button.TextSize = 12
        button.Font = Enum.Font.GothamSemibold
        button.AutoButtonColor = false
        button.ZIndex = 2512
        button.Parent = parent

        local c = Instance.new'UICorner'

        c.CornerRadius = UDim.new(0, 7)
        c.Parent = button

        local st = Instance.new'UIStroke'

        st.Thickness = 1
        st.Color = Color3.fromRGB(240, 244, 247)
        st.Parent = button

        return button
    end
    local function makeRow(label, settingName)
        local row = Instance.new'Frame'

        row.Size = UDim2.new(1, 0, 0, 22)
        row.BackgroundTransparency = 1
        row.ZIndex = 2503
        row.Parent = Rows

        local text = Instance.new'TextLabel'

        text.Size = UDim2.new(0.58, 0, 1, 0)
        text.BackgroundTransparency = 1
        text.Text = label
        text.TextColor3 = Color3.fromRGB(40, 51, 62)
        text.TextSize = 13
        text.Font = Enum.Font.GothamMedium
        text.TextXAlignment = Enum.TextXAlignment.Left
        text.ZIndex = 2504
        text.Parent = row

        local button = makeButton(row, keyName(KeyboardSettings[settingName]), 0.42, 0.58)

        return button
    end

    local autoParryButton, autoSpamButton, manualRow = makeRow('Auto Parry', 'AutoParry'), makeRow('Auto Spam', 'AutoSpam'), Instance.new'Frame'

    manualRow.Size = UDim2.new(1, 0, 0, 22)
    manualRow.BackgroundTransparency = 1
    manualRow.ZIndex = 2503
    manualRow.Parent = Rows

    local manualText = Instance.new'TextLabel'

    manualText.Size = UDim2.new(0.34, 0, 1, 0)
    manualText.BackgroundTransparency = 1
    manualText.Text = 'Manual Spam'
    manualText.TextColor3 = Color3.fromRGB(40, 51, 62)
    manualText.TextSize = 13
    manualText.Font = Enum.Font.GothamMedium
    manualText.TextXAlignment = Enum.TextXAlignment.Left
    manualText.ZIndex = 2504
    manualText.Parent = manualRow

    local manualKeyButton, manualModeButton = makeButton(manualRow, keyName(KeyboardSettings.ManualSpam), 0.28, 0.34), makeButton(manualRow, KeyboardSettings.ManualSpamMode, 0.38, 0.62)

    local function animateMode(open)
        modeOpen = open

        if open then
            modePanel.Visible = true
            modePanel.Size = UDim2.new(1, -20, 0, 0)
            modePanel.Position = UDim2.fromOffset(10, 123)

            TweenService:Create(Main, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Size = UDim2.fromOffset(260, 180),
            }):Play()
            TweenService:Create(modePanel, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Size = UDim2.new(1, -20, 0, 46),
            }):Play()
        else
            local tween = TweenService:Create(modePanel, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
                Size = UDim2.new(1, -20, 0, 0),
            })

            tween:Play()
            TweenService:Create(Main, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
                Size = UDim2.fromOffset(260, 126),
            }):Play()
            tween.Completed:Connect(function()
                if not modeOpen then
                    modePanel.Visible = false
                end
            end)
        end
    end

    local holdOption, onceOption = makeButton(modePanel, 'Hold to Spam', 0.5, 0), makeButton(modePanel, 'Press Once to Spam', 0.5, 0.5)

    local function selectMode(mode)
        KeyboardSettings.ManualSpamMode = mode
        manualModeButton.Text = mode

        animateMode(false)
    end

    manualModeButton.MouseButton1Click:Connect(function()
        animateMode(not modeOpen)
    end)
    holdOption.MouseButton1Click:Connect(function()
        selectMode'Hold to Spam'
    end)
    onceOption.MouseButton1Click:Connect(function()
        selectMode'Press Once to Spam'
    end)

    local function beginKeyCapture(settingName, button)
        if KeyboardCapture then
            return
        end

        KeyboardCapture = settingName
        button.Text = 'Press a key...'

        task.spawn(function()
            local timeout = os.clock() + 8

            while KeyboardCapture == settingName and os.clock() < timeout do
                task.wait()
            end

            if KeyboardCapture == settingName then
                KeyboardCapture = nil
                button.Text = keyName(KeyboardSettings[settingName])
            end
        end)
    end

    autoParryButton.MouseButton1Click:Connect(function()
        beginKeyCapture('AutoParry', autoParryButton)
    end)
    autoSpamButton.MouseButton1Click:Connect(function()
        beginKeyCapture('AutoSpam', autoSpamButton)
    end)
    manualKeyButton.MouseButton1Click:Connect(function()
        beginKeyCapture('ManualSpam', manualKeyButton)
    end)

    KeyboardConnections.capture = UserInputService.InputBegan:Connect(function(
        input,
        processed
    )
        if not isKeyboardInput(input) then
            return
        end
        if KeyboardCapture then
            local name = KeyboardCapture

            KeyboardCapture = nil
            KeyboardCaptureConsumed = true

            SetKeyboardKey(name, input.KeyCode)

            local button = name == 'AutoParry' and autoParryButton or name == 'AutoSpam' and autoSpamButton or manualKeyButton

            button.Text = keyName(input.KeyCode)

            return
        end
    end)
    KeyboardConnections.inputBegan = UserInputService.InputBegan:Connect(function(
        input,
        processed
    )
        if KeyboardCaptureConsumed then
            KeyboardCaptureConsumed = false

            return
        end
        if processed or not isKeyboardInput(input) or KeyboardCapture then
            return
        end
        if input.KeyCode == KeyboardSettings.AutoParry then
            local state = not System.__properties.__autoparry_enabled

            System.__properties.__autoparry_enabled = state
            System.__properties.__play_animation = state

            if state then
                System.autoparry.start()
            else
                System.autoparry.stop()
            end
        elseif input.KeyCode == KeyboardSettings.AutoSpam then
            local state = not System.__properties.__auto_spam_enabled

            System.__properties.__auto_spam_enabled = state

            if state then
                System.auto_spam.start()
            else
                System.auto_spam.stop()
            end
        elseif input.KeyCode == KeyboardSettings.ManualSpam then
            if KeyboardSettings.ManualSpamMode == 'Press Once to Spam' then
                toggleManualKeyboardSpam()
            else
                if not System.__properties.__manual_spam_enabled then
                    _G.manualSpamEnabled = true
                    _G.VIREX = _G.VIREX or {}
                    _G.VIREX.manualSpamEnabled = true

                    System.manual_spam.start()
                end
            end
        end
    end)
    KeyboardConnections.inputEnded = UserInputService.InputEnded:Connect(function(
        input
    )
        if not isKeyboardInput(input) or KeyboardCapture then
            return
        end
        if input.KeyCode == KeyboardSettings.ManualSpam and KeyboardSettings.ManualSpamMode == 'Hold to Spam' then
            stopManualKeyboardSpam()
        end
    end)

    local dragging, dragStart, startPos = false

    KeyboardConnections.dragBegan = Main.InputBegan:Connect(function(input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end)
    KeyboardConnections.dragChanged = UserInputService.InputChanged:Connect(function(
        input
    )
        if not dragging then
            return
        end
        if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        local delta = input.Position - dragStart

        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end)
    KeyboardConnections.dragEnded = UserInputService.InputEnded:Connect(function(
        input
    )
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end
local function DestroyKeyboardUI()
    KeyboardCapture = nil

    DisconnectConnections(KeyboardConnections)

    if KeyboardGui then
        KeyboardGui:Destroy()

        KeyboardGui = nil
    end
end

DisconnectConnections = function(tbl)
    for _, connection in pairs(tbl)do
        pcall(function()
            connection:Disconnect()
        end)
    end

    table.clear(tbl)
end

local function CreateSmallActionUI(kind)
    local isTrigger = (kind == 'Trigger')
    local existing, connections = isTrigger and TriggerGui or ManualSpamGui, isTrigger and TriggerConnections or ManualSpamConnections

    if existing and existing.Parent then
        existing.Enabled = true

        return
    end

    local gui = Instance.new'ScreenGui'

    gui.Name = isTrigger and 'VIREX_TriggerUI' or 'VIREX_SpamUI'
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent = CoreGui

    if isTrigger then
        TriggerGui = gui
    else
        ManualSpamGui = gui
        _G.manualSpamEnabled = false
        _G.VIREX = _G.VIREX or {}
        _G.VIREX.manualSpamEnabled = false
    end

    local Main = Instance.new'Frame'

    Main.Size = UDim2.fromOffset(180, 60)
    Main.Position = UDim2.new(0.5, -90, 0.5, -30)
    Main.BackgroundColor3 = Color3.fromRGB(225, 232, 237)
    Main.BorderSizePixel = 0
    Main.Active = true
    Main.ZIndex = 999
    Main.Parent = gui

    local UICorner = Instance.new'UICorner'

    UICorner.CornerRadius = UDim.new(0, 13)
    UICorner.Parent = Main

    local Stroke = Instance.new'UIStroke'

    Stroke.Thickness = 2
    Stroke.Color = Color3.fromRGB(255, 255, 255)
    Stroke.Transparency = 0.35
    Stroke.Parent = Main

    local Gradient = Instance.new'UIGradient'

    Gradient.Rotation = 90
    Gradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(202, 211, 219)),
        ColorSequenceKeypoint.new(0.3, Color3.fromRGB(230, 236, 242)),
        ColorSequenceKeypoint.new(0.7, Color3.fromRGB(210, 219, 227)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(247, 250, 252)),
    }
    Gradient.Parent = Main

    local Button = Instance.new'TextButton'

    Button.Size = UDim2.new(1, 0, 1, 0)
    Button.BackgroundTransparency = 1
    Button.Text = isTrigger and 'TRIGGER' or 'SPAM'
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.TextSize = 18
    Button.Font = Enum.Font.GothamBold
    Button.AutoButtonColor = false
    Button.ZIndex = 1000
    Button.Parent = Main

    local dragging, dragThreshold, dragCandidate, dragStart, startPos, dragInput = false, 6, false

    local function isOnBorder(inputPosition)
        local absolutePosition, absoluteSize = Main.AbsolutePosition, Main.AbsoluteSize
        local x, y, border = inputPosition.X - absolutePosition.X, inputPosition.Y - absolutePosition.Y, 10

        return x >= 0 and x <= absoluteSize.X and y >= 0 and y <= absoluteSize.Y and (x <= border or x >= absoluteSize.X - border or y <= border or y >= absoluteSize.Y - border)
    end

    if isTrigger then
        connections.button = Button.MouseButton1Click:Connect(function()
            local state = not System.__properties.__triggerbot_enabled

            System.__properties.__triggerbot_enabled = state

            System.triggerbot.enable(state)

            Button.Text = state and 'OFF' or 'TRIGGER'

            Notify('Trigger', state and 'ON' or 'OFF', 2)
        end)
    else
        connections.button = Button.MouseButton1Click:Connect(function()
            local state = not _G.manualSpamEnabled

            _G.manualSpamEnabled = state
            _G.VIREX.manualSpamEnabled = state
            System.__properties.__manual_spam_enabled = state
            macroSpamActive = state

            if state then
                System.manual_spam.start()

                Button.Text = 'OFF'

                Notify('Manual Spam', 'ON', 2)
            else
                System.manual_spam.stop()

                Button.Text = 'SPAM'

                Notify('Manual Spam', 'OFF', 2)
            end
        end)
    end

    connections.inputBegan = UserInputService.InputBegan:Connect(function(
        input
    )
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end
        if not isOnBorder(input.Position) then
            dragCandidate = false

            return
        end

        dragCandidate = true
        dragging = false
        dragInput = input
        dragStart = input.Position
        startPos = Main.Position
    end)
    connections.inputChanged = UserInputService.InputChanged:Connect(function(
        input
    )
        if not dragCandidate then
            return
        end
        if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        local delta = input.Position - dragStart

        if not dragging then
            if math.abs(delta.X) < dragThreshold and math.abs(delta.Y) < dragThreshold then
                return
            end

            dragging = true
        end

        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end)
    connections.inputEnded = UserInputService.InputEnded:Connect(function(
        input
    )
        if input == dragInput or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
            dragCandidate = false
            dragInput = nil
        end
    end)
end
local function CreateCurveUI()
    if CurveGui and CurveGui.Parent then
        CurveGui.Enabled = true

        return
    end

    local gui = Instance.new'ScreenGui'

    gui.Name = 'VIREX_CurveUI'
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent = CoreGui
    CurveGui = gui

    local Main = Instance.new'Frame'

    Main.Name = 'CurveUI'
    Main.AnchorPoint = Vector2.new(0.5, 0)
    Main.Size = UDim2.fromOffset(118, 42)
    Main.Position = UDim2.new(0.5, 0, 0, 16)
    Main.BackgroundColor3 = Color3.fromRGB(217, 226, 232)
    Main.BackgroundTransparency = 0.04
    Main.BorderSizePixel = 0
    Main.ClipsDescendants = true
    Main.Active = true
    Main.ZIndex = 2000
    Main.Parent = gui

    local Corner = Instance.new'UICorner'

    Corner.CornerRadius = UDim.new(0, 14)
    Corner.Parent = Main

    local Gradient = Instance.new'UIGradient'

    Gradient.Rotation = 0
    Gradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(203, 212, 220)),
        ColorSequenceKeypoint.new(0.48, Color3.fromRGB(225, 233, 240)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(250, 252, 254)),
    }
    Gradient.Parent = Main

    local Stroke = Instance.new'UIStroke'

    Stroke.Thickness = 1.5
    Stroke.Color = Color3.fromRGB(255, 255, 255)
    Stroke.Transparency = 0.3
    Stroke.Parent = Main

    local Header = Instance.new'TextButton'

    Header.Name = 'Header'
    Header.Size = UDim2.new(1, -10, 0, 42)
    Header.Position = UDim2.fromOffset(5, 0)
    Header.BackgroundTransparency = 1
    Header.Text = tostring(Selected_Parry_Type or 'Camera')
    Header.TextColor3 = Color3.fromRGB(255, 255, 255)
    Header.TextSize = 14
    Header.Font = Enum.Font.GothamBold
    Header.AutoButtonColor = false
    Header.ZIndex = 2002
    Header.Parent = Main

    local OptionsHolder = Instance.new'Frame'

    OptionsHolder.Name = 'Options'
    OptionsHolder.Position = UDim2.fromOffset(8, 50)
    OptionsHolder.Size = UDim2.new(1, -16, 1, -58)
    OptionsHolder.BackgroundTransparency = 1
    OptionsHolder.Visible = false
    OptionsHolder.ZIndex = 2002
    OptionsHolder.Parent = Main

    local Grid = Instance.new'UIGridLayout'

    Grid.CellSize = UDim2.fromOffset(136, 29)
    Grid.CellPadding = UDim2.fromOffset(8, 5)
    Grid.HorizontalAlignment = Enum.HorizontalAlignment.Center
    Grid.VerticalAlignment = Enum.VerticalAlignment.Top
    Grid.Parent = OptionsHolder

    local expanded, current, CLOSED_WIDTH, OPEN_WIDTH, OPEN_HEIGHT = false, Selected_Parry_Type or 'Camera', 118, 296, 268

    local function setHeader()
        Header.Text = tostring(current)
    end
    local function closeUI()
        expanded = false
        OptionsHolder.Visible = false

        local heightTween = TweenService:Create(Main, TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
            Size = UDim2.fromOffset(OPEN_WIDTH, 42),
        })

        heightTween:Play()
        heightTween.Completed:Wait()
        TweenService:Create(Main, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(CLOSED_WIDTH, 42),
        }):Play()
    end
    local function setSelected(value)
        current = value
        Selected_Parry_Type = value
        CurveType = value

        setHeader()
        closeUI()
    end

    for _, name in ipairs(CURVE_NAMES)do
        local Option = Instance.new'TextButton'

        Option.Name = name
        Option.Size = UDim2.fromOffset(136, 29)
        Option.BackgroundColor3 = Color3.fromRGB(207, 217, 225)
        Option.BackgroundTransparency = 0.18
        Option.BorderSizePixel = 0
        Option.Text = name
        Option.TextColor3 = Color3.fromRGB(255, 255, 255)
        Option.TextSize = 12
        Option.Font = Enum.Font.GothamSemibold
        Option.AutoButtonColor = false
        Option.ZIndex = 2003
        Option.Parent = OptionsHolder

        local OptionCorner = Instance.new'UICorner'

        OptionCorner.CornerRadius = UDim.new(0, 9)
        OptionCorner.Parent = Option

        local OptionGradient = Instance.new'UIGradient'

        OptionGradient.Color = ColorSequence.new{
            ColorSequenceKeypoint.new(0, Color3.fromRGB(245, 248, 251)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(224, 232, 239)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(195, 207, 219)),
        }
        OptionGradient.Parent = Option
        CurveConnections['option_' .. name] = Option.MouseButton1Click:Connect(function(
        )
            setSelected(name)
        end)
    end

    CurveConnections.selected = Header.MouseButton1Click:Connect(function()
        if expanded then
            closeUI()

            return
        end

        expanded = true
        Header.Text = tostring(current)

        TweenService:Create(Main, TweenInfo.new(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(OPEN_WIDTH, 42),
        }):Play()
        task.wait(0.32)

        if not expanded then
            return
        end

        OptionsHolder.Visible = true

        TweenService:Create(Main, TweenInfo.new(0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(OPEN_WIDTH, OPEN_HEIGHT),
        }):Play()
    end)

    local dragging, dragStart, startPos, dragInput = false

    CurveConnections.inputBegan = UserInputService.InputBegan:Connect(function(
        input
    )
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        local p, pos, size = input.Position, Main.AbsolutePosition, Main.AbsoluteSize

        if p.X < pos.X or p.X > pos.X + size.X or p.Y < pos.Y or p.Y > pos.Y + size.Y then
            return
        end
        if expanded and p.Y >= pos.Y + 45 then
            return
        end

        dragging = true
        dragInput = input
        dragStart = p
        startPos = Main.Position
    end)
    CurveConnections.inputChanged = UserInputService.InputChanged:Connect(function(
        input
    )
        if not dragging then
            return
        end
        if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        local delta = input.Position - dragStart

        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end)
    CurveConnections.inputEnded = UserInputService.InputEnded:Connect(function(
        input
    )
        if input == dragInput or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
            dragInput = nil
        end
    end)
end
local function DestroyCurveUI()
    DisconnectConnections(CurveConnections)

    if CurveGui then
        CurveGui:Destroy()

        CurveGui = nil
    end
end
local function CreateTriggerUI()
    CreateSmallActionUI'Trigger'
end
local function DestroyTriggerUI()
    System.__properties.__triggerbot_enabled = false

    System.triggerbot.enable(false)
    DisconnectConnections(TriggerConnections)

    if TriggerGui then
        TriggerGui:Destroy()

        TriggerGui = nil
    end
end

local animation_system = {
    storage = {},
    current = nil,
    track = nil,
}

function animation_system.load_animations()
    local emotes_folder = game:GetService'ReplicatedStorage'.Misc.Emotes

    for _, animation in pairs(emotes_folder:GetChildren())do
        if animation:IsA'Animation' and animation:GetAttribute'EmoteName' then
            local emote_name = animation:GetAttribute'EmoteName'

            animation_system.storage[emote_name] = animation
        end
    end
end
function animation_system.get_emotes_list()
    local emotes_list = {}

    for emote_name in pairs(animation_system.storage)do
        table.insert(emotes_list, emote_name)
    end

    table.sort(emotes_list)

    return emotes_list
end
function animation_system.play(emote_name)
    local animation_data = animation_system.storage[emote_name]

    if not animation_data or not LocalPlayer.Character then
        return false
    end

    local humanoid = LocalPlayer.Character:FindFirstChild'Humanoid'

    if not humanoid then
        return false
    end

    local animator = humanoid:FindFirstChild'Animator'

    if not animator then
        return false
    end
    if animation_system.track then
        animation_system.track:Stop()
        animation_system.track:Destroy()
    end

    animation_system.track = animator:LoadAnimation(animation_data)

    animation_system.track:Play()

    animation_system.current = emote_name

    return true
end
function animation_system.stop()
    if animation_system.track then
        animation_system.track:Stop()
        animation_system.track:Destroy()

        animation_system.track = nil
    end

    animation_system.current = nil
end
function animation_system.start()
    if not System.__properties.__connections.animations then
        System.__properties.__connections.animations = RunService.Heartbeat:Connect(function(
        )
            if not LocalPlayer.Character or not LocalPlayer.Character.PrimaryPart then
                return
            end

            local speed = LocalPlayer.Character.PrimaryPart.AssemblyLinearVelocity.Magnitude

            if speed > 30 and getgenv().AutoStop then
                if animation_system.track and animation_system.track.IsPlaying then
                    animation_system.track:Stop()
                end
            else
                if animation_system.current and (not animation_system.track or not animation_system.track.IsPlaying) then
                    animation_system.play(animation_system.current)
                end
            end
        end)
    end
end
function animation_system.cleanup()
    animation_system.stop()

    if System.__properties.__connections.animations then
        System.__properties.__connections.animations:Disconnect()

        System.__properties.__connections.animations = nil
    end
end

animation_system.load_animations()

local emotes_data = animation_system.get_emotes_list()
local _ = emotes_data[1]

getgenv().AutoParryMode = getgenv().AutoParryMode or 'Remote'
getgenv().ManualSpamMode = getgenv().ManualSpamMode or 'Remote'
getgenv().AutoSpamMode = getgenv().AutoSpamMode or 'Remote'
getgenv().AutoSpamAnimationFix = getgenv().AutoSpamAnimationFix ~= false
getgenv().AutoSpamNotify = getgenv().AutoSpamNotify or false
getgenv().ManualSpamAnimationFix = true
macroAnimFix = true

local v2 = v:CreateWindow{
    Name = 'Scarlet Hub',
    DefaultTab = 'Combat',
}
local defaultTab, statusHandle = (v2:GetDefaultTab())

local function setStatus(message)
    if statusHandle then
        pcall(function()
            statusHandle:Set{
                Name = 'Status',
                Text = tostring(message),
            }
        end)
    end
end

local combat = v2:CreateTab{
    Name = 'Combat',
    SectionsExpanded = true,
}
local combatStatus = combat:CreateSection{
    Name = 'COMBAT STATUS',
    Expanded = true,
}

statusHandle = combatStatus:CreateText{
    Name = 'Status',
    Text = 'COMBAT READY',
}

local autoParrySec = combat:CreateSection{
    Name = 'AUTO PARRY',
    Expanded = true,
}

autoParrySec:CreateToggle{
    Name = 'Auto Parry',
    Default = false,
    Callback = function(state)
        System.__properties.__autoparry_enabled = state
        System.__properties.__play_animation = state

        if state then
            System.autoparry.start()
        else
            System.autoparry.stop()
        end

        setStatus('AUTO PARRY ' .. (state and 'ENABLED' or 'DISABLED'))
        Notify('Auto Parry', state and 'Enabled' or 'Disabled', 2)
    end,
}
autoParrySec:CreateDropdown{
    Name = 'Parry Mode',
    Options = {
        'Remote',
        'Keypress',
    },
    Default = 'Remote',
    Callback = function(value)
        getgenv().AutoParryMode = value

        setStatus('PARRY MODE: ' .. tostring(value))
    end,
}
autoParrySec:CreateSlider{
    Name = 'Accuracy',
    Min = 1,
    Max = 100,
    Default = 50,
    Increment = 1,
    Callback = function(value)
        System.__properties.__accuracy = value

        if type(update_divisor) == 'function' then
            pcall(update_divisor)
        end

        setStatus('ACCURACY: ' .. tostring(value))
    end,
}
autoParrySec:CreateToggle{
    Name = 'Random Accuracy',
    Default = false,
    Callback = function(state)
        System.__properties.__randomized_accuracy_enabled = state

        if state and type(update_randomized_accuracy) == 'function' then
            pcall(update_randomized_accuracy)
        end

        setStatus('RANDOM ACCURACY ' .. (state and 'ENABLED' or 'DISABLED'))
    end,
}
autoParrySec:CreateToggle{
    Name = 'Auto Ability',
    Default = false,
    Callback = function(state)
        getgenv().AutoAbility = state

        setStatus('AUTO ABILITY ' .. (state and 'ENABLED' or 'DISABLED'))
    end,
}

local curveSec = combat:CreateSection{
    Name = 'CURVE / DETECTION',
    Expanded = true,
}

curveSec:CreateToggle{
    Name = 'Curve UI',
    Default = false,
    Callback = function(state)
        if state then
            CreateCurveUI()
            Notify('Curve UI', 'Enabled', 2)
        else
            DestroyCurveUI()
            Notify('Curve UI', 'Disabled', 2)
        end
    end,
}
curveSec:CreateToggle{
    Name = 'Random Curve',
    Default = false,
    Callback = function(state)
        if state then
            if not System.__properties.__connections.__random_curve then
                System.__properties.__connections.__random_curve = RunService.PreSimulation:Connect(function(
                )
                    Selected_Parry_Type = CURVE_NAMES[math.random(1, #CURVE_NAMES)]
                end)
            end
        elseif System.__properties.__connections.__random_curve then
            System.__properties.__connections.__random_curve:Disconnect()

            System.__properties.__connections.__random_curve = nil
            Selected_Parry_Type = CurveType
        end

        setStatus('RANDOM CURVE ' .. (state and 'ENABLED' or 'DISABLED'))
    end,
}
curveSec:CreateToggle{
    Name = 'Infinity Detection',
    Default = false,
    Callback = function(s)
        System.__config.__detections.__infinity = s
    end,
}
curveSec:CreateToggle{
    Name = 'Death Slash Detection',
    Default = false,
    Callback = function(s)
        System.__config.__detections.__deathslash = s
    end,
}
curveSec:CreateToggle{
    Name = 'Time Hole Detection',
    Default = false,
    Callback = function(s)
        System.__config.__detections.__timehole = s
    end,
}
curveSec:CreateToggle{
    Name = 'Slashes Of Fury Detection',
    Default = false,
    Callback = function(s)
        System.__config.__detections.__slashesoffury = s
    end,
}
curveSec:CreateToggle{
    Name = 'Phantom Detection',
    Default = false,
    Callback = function(s)
        System.__config.__detections.__phantom = s
    end,
}

local spamSec = combat:CreateSection{
    Name = 'SPAM / TRIGGER',
    Expanded = true,
}

spamSec:CreateToggle{
    Name = 'Triggerbot',
    Default = false,
    Callback = function(state)
        if state then
            CreateTriggerUI()
            System.triggerbot.enable(true)
        else
            System.triggerbot.enable(false)
            DestroyTriggerUI()
        end

        setStatus('TRIGGERBOT ' .. (state and 'ENABLED' or 'DISABLED'))
    end,
}
spamSec:CreateToggle{
    Name = 'Auto Spam',
    Default = false,
    Callback = function(state)
        if state then
            System.auto_spam.start()
        else
            System.auto_spam.stop()
        end

        setStatus('AUTO SPAM ' .. (state and 'ENABLED' or 'DISABLED'))
    end,
}
spamSec:CreateToggle{
    Name = 'Manual Spam UI',
    Default = false,
    Callback = function(state)
        if state then
            CreateKeyboardUI()
            Notify('Keyboard', 'UI enabled', 2)
        else
            DestroyKeyboardUI()
            Notify('Keyboard', 'UI disabled', 2)
        end
    end,
}

do
    local RunService, Stats, Players, activeUI = game:GetService'RunService', game:GetService'Stats', game:GetService'Players', rawget(_G, 'ScarletUI')

    if activeUI and type(activeUI.OnUnload) == 'function' then
        activeUI:OnUnload(function()
            System.__properties.__autoparry_enabled = false

            System.autoparry.stop()
            System.auto_spam.stop()
            System.manual_spam.stop()
            System.triggerbot.enable(false)

            for _, key in ipairs{
                '__manual_spam',
                '__random_curve',
            }do
                local connection = System.__properties.__connections[key]

                if connection then
                    connection:Disconnect()
                end

                System.__properties.__connections[key] = nil
            end
        end)
        activeUI:OnUnload(stopOldNotificationWatch)
    end
    if activeUI and type(activeUI.AddSidebarStat) == 'function' then
        local fpsStat, pingStat, seconds, frames, stopped, connection = activeUI:AddSidebarStat{
            Name = 'FPS',
            Icon = '\u{25f7}',
            Initial = '...',
        }, activeUI:AddSidebarStat{
            Name = 'PING',
            Icon = '\u{2301}',
            Initial = '...',
        }, 0, 0, false

        local function updatePing()
            local ok, value = pcall(function()
                return Stats.Network.ServerStatsItem['Data Ping']:GetValue()
            end)

            if not ok or type(value) ~= 'number' then
                ok, value = pcall(function()
                    local p = Players.LocalPlayer

                    return p and p:GetNetworkPing() * 1000
                end)
            end
            if ok and type(value) == 'number' then
                pingStat:SetValue(tostring(math.floor(value + 0.5)) .. ' ms')
            else
                pingStat:SetValue'-- ms'
            end
        end

        updatePing()

        connection = RunService.RenderStepped:Connect(function(dt)
            if stopped or activeUI.Unloaded then
                return
            end
            if type(dt) ~= 'number' or dt <= 0 then
                return
            end

            seconds += dt
            frames += 1

            if seconds >= 0.5 then
                fpsStat:SetValue(tostring(math.floor(frames / seconds + 0.5)) .. ' FPS')
                updatePing()

                seconds, frames = 0, 0
            end
        end)

        activeUI:OnUnload(function()
            stopped = true

            if connection then
                connection:Disconnect()
            end
        end)
    end
end

v:Finalize{
    Window = v2,
    MainTab = defaultTab,
    ShowMainTab = true,
}