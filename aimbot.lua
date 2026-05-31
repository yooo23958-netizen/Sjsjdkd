--[[ 
    IRUIN HUB | v5.8.4
    [OBFUSCATED EDITION]
]]

local _0x726179 = loadstring(game:HttpGet('\104\116\116\112\115\58\47\47\115\105\114\105\117\115\46\109\101\110\117\47\114\97\121\102\105\101\108\100'))()
local _0x506C = game:GetService("\80\108\97\121\101\114\115")
local _0x5253 = game:GetService("\82\117\110\83\101\114\118\105\99\101")
local _0x5655 = game:GetService("\86\105\114\116\117\97\108\85\115\101\114")

local _0x4C50 = _0x506C.LocalPlayer
local _0x4341 = workspace.CurrentCamera

local _0x4346 = {
    _0x4145 = false, _0x4E45 = false, _0x5743 = true, _0x4652 = 150,
    _0x5346 = true, _0x5753 = 16, _0x5442 = "\72\101\97\100", _0x5353 = 0.2,
    _0x5247 = 1000, _0x414B = false, _0x5444 = 0.5, _0x4143 = false,
    _0x4545 = false, _0x4643 = Color3.fromRGB(255, 255, 255)
}

local _0x4E43 = {}
local _0x4C4E = 0
local _0x4C54 = tick()
local _0x4354 = 1

local _0x464F = Drawing.new("\67\105\114\99\108\101")
_0x464F.Thickness = 1.5
_0x464F.Transparency = 0.5
_0x464F.Filled = false
_0x464F.Visible = false

local _0x5749 = _0x726179:CreateWindow({
    Name = "\65\105\109\98\111\116\32\124\32\105\114\117\105\110\32\104\117\98",
    LoadingTitle = "\73\114\117\105\110\32\72\117\98\32\118\53\46\56\46\52",
    ConfigurationSaving = { Enabled = false }
})

local _0x5441 = _0x5749:CreateTab("\65\105\109\98\111\116", "\99\114\111\115\115\104\97\105\114")
local _0x544E = _0x5749:CreateTab("\78\80\67\115", "\98\111\116")
local _0x5443 = _0x5749:CreateTab("\67\111\109\98\97\116", "\122\97\112")
local _0x5445 = _0x5749:CreateTab("\69\83\80", "\101\121\101")
local _0x5446 = _0x5749:CreateTab("\70\79\86", "\109\97\120\105\109\105\122\101")
local _0x544D = _0x5749:CreateTab("\77\105\115\99", "\115\101\116\116\105\110\103\115")

local function _0x4956(_p, _c)
    if not _0x4346._0x5743 then return true end
    local _rp = RaycastParams.new()
    _rp.FilterType = Enum.RaycastFilterType.Exclude
    _rp.FilterDescendantsInstances = {_0x4C50.Character, _0x4341}
    local _res = workspace:Raycast(_0x4341.CFrame.Position, (_p.Position - _0x4341.CFrame.Position).Unit * _0x4346._0x5247, _rp)
    return _res and _res.Instance:IsDescendantOf(_c) or false
end

local function _0x5242()
    local _nc = {}
    local _rt = workspace
    for _, _o in ipairs(_rt:GetDescendants()) do
        if _o:IsA("\77\111\100\101\108") and _o:FindFirstChild("\72\117\109\97\110\111\105\100") and _o:FindFirstChild("\72\117\109\97\110\111\105\100\82\111\111\116\80\97\114\116") then
            if not _0x506C:GetPlayerFromCharacter(_o) and _o ~= _0x4C50.Character then
                table.insert(_nc, _o)
            end
        end
    end
    _0x4E43 = _nc
end

local function _0x4754(_m)
    local _cl, _sd = nil, _0x4346._0x4652
    local _ct = Vector2.new(_0x4341.ViewportSize.X/2, _0x4341.ViewportSize.Y/2)
    local _l = (_m == "\80") and _0x506C:GetPlayers() or _0x4E43
    for _, _v in ipairs(_l) do
        local _ch = (_m == "\80") and (_v ~= _0x4C50 and _v.Character) or _v
        if _ch and _ch:FindFirstChild("\72\117\109\97\110\111\105\100") and _ch.Humanoid.Health > 0 then
            local _pt = _ch:FindFirstChild(_0x4346._0x5442) or _ch:FindFirstChild("\72\117\109\97\110\111\105\100\82\111\111\116\80\97\114\116")
            if _pt then
                local _ps, _os = _0x4341:WorldToViewportPoint(_pt.Position)
                if _os then
                    local _mg = (Vector2.new(_ps.X, _ps.Y) - _ct).Magnitude
                    if _mg < _sd and _0x4956(_pt, _ch) then _sd = _mg; _cl = _ch end
                end
            end
        end
    end
    return _cl
end

local function _0x474E()
    local _tgs = {}
    for _, _p in ipairs(_0x506C:GetPlayers()) do
        if _p ~= _0x4C50 and _p.Character and _p.Character:FindFirstChild("\72\117\109\97\110\111\105\100") and _p.Character.Humanoid.Health > 0 then
            table.insert(_tgs, _p.Character)
        end
    end
    if #_tgs == 0 then return nil end
    if tick() - _0x4C54 >= _0x4346._0x5444 then
        _0x4354 = (_0x4354 % #_tgs) + 1
        _0x4C54 = tick()
    end
    return _tgs[_0x4354]
end

_0x5441:CreateToggle({Name = "\80\108\97\121\101\114\32\65\105\109\98\111\116", CurrentValue = false, Callback = function(_v) _0x4346._0x4145 = _v end})
_0x5441:CreateToggle({Name = "\87\97\108\108\32\67\104\101\99\107", CurrentValue = true, Callback = function(_v) _0x4346._0x5743 = _v end})
_0x5441:CreateSlider({Name = "\83\110\97\112\32\83\112\101\101\100", Range = {0.1, 1}, Increment = 0.1, CurrentValue = 0.2, Callback = function(_v) _0x4346._0x5353 = _v end})

_0x544E:CreateToggle({Name = "\69\110\97\98\108\101\32\78\80\67\32\65\105\109", CurrentValue = false, Callback = function(_v) _0x4346._0x4E45 = _v end})

_0x5443:CreateToggle({Name = "\65\117\116\111\32\84\80\32\75\105\108\108", CurrentValue = false, Callback = function(_v) _0x4346._0x414B = _v end})
_0x5443:CreateSlider({Name = "\84\80\32\68\101\108\97\121", Range = {0.1, 5}, Increment = 0.1, CurrentValue = 0.5, Callback = function(_v) _0x4346._0x5444 = _v end})
_0x5443:CreateToggle({Name = "\65\117\116\111\32\67\108\105\99\107\101\114", CurrentValue = false, Callback = function(_v) _0x4346._0x4143 = _v end})

_0x5445:CreateToggle({Name = "\80\108\97\121\101\114\32\69\83\80", CurrentValue = false, Callback = function(_v) _0x4346._0x4545 = _v end})

_0x5446:CreateToggle({Name = "\83\104\111\119\32\70\79\86\32\67\105\114\99\108\101", CurrentValue = true, Callback = function(_v) _0x4346._0x5346 = _v end})
_0x5446:CreateSlider({Name = "\70\79\86\32\83\105\122\101", Range = {10, 800}, Increment = 5, CurrentValue = 150, Callback = function(_v) _0x4346._0x4652 = _v end})

_0x544D:CreateSlider({Name = "\87\97\108\107\83\112\101\101\100", Range = {16, 250}, Increment = 1, CurrentValue = 16, Callback = function(_v) _0x4346._0x5753 = _v end})

_0x5253.RenderStepped:Connect(function()
    _0x464F.Visible = _0x4346._0x5346
    _0x464F.Radius = _0x4346._0x4652
    _0x464F.Position = Vector2.new(_0x4341.ViewportSize.X / 2, _0x4341.ViewportSize.Y / 2)
    _0x464F.Color = _0x4346._0x4643

    if tick() - _0x4C4E >= 1.0 then _0x5242() _0x4C4E = tick() end

    local _t = (_0x4346._0x4145 and _0x4754("\80")) or (_0x4346._0x4E45 and _0x4754("\78"))
    if _t then
        local _b = _t:FindFirstChild(_0x4346._0x5442) or _t:FindFirstChild("\72\117\109\97\110\111\105\100\82\111\111\116\80\97\114\116")
        if _b then _0x4341.CFrame = _0x4341.CFrame:Lerp(CFrame.new(_0x4341.CFrame.Position, _b.Position), _0x4346._0x5353) end
    end

    if _0x4346._0x414B and _0x4C50.Character then
        local _tk = _0x474E()
        if _tk then _0x4C50.Character:PivotTo(_tk.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)) end
    end

    for _, _p in ipairs(_0x506C:GetPlayers()) do
        if _p ~= _0x4C50 and _p.Character then
            local _h = _p.Character:FindFirstChild("\73\114\117\105\110\69\83\80")
            if _0x4346._0x4545 then
                if not _h then _h = Instance.new("\72\105\103\104\108\105\103\104\116", _p.Character) _h.Name = "\73\114\117\105\110\69\83\80" _h.FillColor = Color3.fromRGB(255, 0, 0) end
            elseif _h then _h:Destroy() end
        end
    end

    if _0x4346._0x4143 then
        _0x5655:Button1Down(Vector2.new(1,1), _0x4341.CFrame)
        task.wait(0.01)
        _0x5655:Button1Up(Vector2.new(1,1), _0x4341.CFrame)
    end

    if _0x4C50.Character and _0x4C50.Character:FindFirstChild("\72\117\109\97\110\111\105\100") then
        _0x4C50.Character.Humanoid.WalkSpeed = _0x4346._0x5753
    end
end)

_0x5242()
_0x726179:Notify({Title = "\73\82\85\73\78\32\72\85\66", Content = "\83\121\115\116\101\109\32\79\98\102\117\115\99\97\116\101\100", Duration = 3})
