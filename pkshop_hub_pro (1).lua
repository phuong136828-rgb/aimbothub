if not game:IsLoaded() then game.Loaded:Wait() end repeat task.wait() until game.Players.LocalPlayer
if getgenv().PKHubUnload then pcall(getgenv().PKHubUnload) end

local Players,RS,UIS,TS,Li=game:GetService("Players"),game:GetService("RunService"),game:GetService("UserInputService"),game:GetService("TweenService"),game:GetService("Lighting")
local lp=Players.LocalPlayer
local C,V2,U,F=Color3.fromRGB,Vector2.new,UDim2.new,UDim2.fromOffset
local W,GB,GBL=Color3.new(1,1,1),Enum.Font.GothamBold,Enum.Font.GothamBlack
local function N(c,p,t) local o=Instance.new(c,p) for k,v in pairs(t or {}) do o[k]=v end return o end
local function Rd(o,r) N("UICorner",o,{CornerRadius=UDim.new(0,r)}) end
local conns,acc,alive,listening={}, {},true,false
local function on(sig,fn) local c=sig:Connect(fn) conns[#conns+1]=c return c end

-- ===== CÀI ĐẶT =====
local S={Aim=false,Hold=true,ShowFov=true,Wall=true,Team=false,Head=true,Speed=30,Fov=150,
    Esp=false,EsHl=true,EsName=true,EsInfo=true,Trace=true,TraceTop=false,Fruit=false,
    Run=false,RunSpeed=40,Jump=false,JumpPow=120,Boost=getgenv().Boost~=false,Key=Enum.KeyCode.RightShift}
local unload,runBoost

-- ===== GUI GỐC =====
local g=N("ScreenGui",nil,{ResetOnSpawn=false,DisplayOrder=999999,IgnoreGuiInset=true,Name="PKShopHub",ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
pcall(function() g.Parent=gethui and gethui() or game.CoreGui end) if not g.Parent then g.Parent=lp.PlayerGui end

local circ=N("Frame",g,{AnchorPoint=V2(.5,.5),BackgroundTransparency=1,Size=F(300,300),Visible=false,ZIndex=2}) Rd(circ,9999)
local cs=N("UIStroke",circ,{Thickness=1.5,Color=W})

local main=N("Frame",g,{Size=F(470,330),Position=U(0,20,.5,-165),BackgroundColor3=C(18,18,24),BorderSizePixel=0,Active=true,ZIndex=10,ClipsDescendants=true}) Rd(main,10)
acc[#acc+1]=N("UIStroke",main,{Thickness=1.5})
local head=N("Frame",main,{Size=U(1,0,0,38),BackgroundColor3=C(26,26,35),BorderSizePixel=0})
local line=N("Frame",head,{Position=U(0,0,1,-2),Size=U(1,0,0,2),BorderSizePixel=0}) acc[#acc+1]=line
local ttl=N("TextLabel",head,{Position=U(0,14,0,0),Size=U(0,200,1,0),BackgroundTransparency=1,Font=GBL,TextSize=16,Text="PK SHOP HUB",TextColor3=W,TextXAlignment=Enum.TextXAlignment.Left}) acc[#acc+1]=ttl
N("TextLabel",head,{Position=U(0,125,0,0),Size=U(0,120,1,0),BackgroundTransparency=1,Font=GB,TextSize=11,Text="Blox Fruits",TextColor3=C(140,140,155),TextXAlignment=Enum.TextXAlignment.Left})
local function HBtn(txt,x,col) local b=N("TextButton",head,{AnchorPoint=V2(1,.5),Position=U(1,x,.5,0),Size=F(24,24),BackgroundColor3=col,Text=txt,TextColor3=W,Font=GB,TextSize=14,AutoButtonColor=false}) Rd(b,6) return b end
local bClose,bMin=HBtn("X",-8,C(200,50,50)),HBtn("-",-38,C(60,60,78))
local side=N("Frame",main,{Position=U(0,0,0,38),Size=U(0,112,1,-38),BackgroundColor3=C(22,22,29),BorderSizePixel=0})
N("UIListLayout",side,{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder}) N("UIPadding",side,{PaddingTop=UDim.new(0,8),PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)})
local content=N("Frame",main,{Position=U(0,112,0,38),Size=U(1,-112,1,-38),BackgroundTransparency=1})

-- Nút tròn PK (mở/đóng menu, dùng cho điện thoại)
local fb=N("TextButton",g,{Size=F(38,38),Position=U(1,-52,0,60),BackgroundColor3=C(18,18,24),Text="PK",Font=GBL,TextSize=14,TextColor3=W,AutoButtonColor=false,ZIndex=11}) Rd(fb,19) acc[#acc+1]=N("UIStroke",fb,{Thickness=2})
fb.MouseButton1Click:Connect(function() main.Visible=not main.Visible end)

-- Kéo cửa sổ
local drag,ds,dp
on(head.InputBegan,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag,ds,dp=true,i.Position,main.Position i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then drag=false end end) end end)
on(UIS.InputChanged,function(i) if drag and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then local d=i.Position-ds main.Position=U(dp.X.Scale,dp.X.Offset+d.X,dp.Y.Scale,dp.Y.Offset+d.Y) end end)
local collapsed=false
bMin.MouseButton1Click:Connect(function() collapsed=not collapsed side.Visible,content.Visible=not collapsed,not collapsed main.Size=collapsed and F(470,38) or F(470,330) end)
bClose.MouseButton1Click:Connect(function() main.Visible=false end)

-- ===== THÀNH PHẦN MENU =====
local pages,tabs,ord={}, {},0
local function nx() ord+=1 return ord end
local function selectTab(n) for k,p in pairs(pages) do local a=(k==n) p.Visible=a tabs[k].BackgroundColor3=a and C(42,42,58) or C(22,22,29) tabs[k].TextColor3=a and W or C(150,150,168) end end
local function Tab(n)
    local b=N("TextButton",side,{LayoutOrder=nx(),Size=U(1,0,0,32),BackgroundColor3=C(22,22,29),BorderSizePixel=0,Text=n,Font=GB,TextSize=13,TextColor3=C(150,150,168),AutoButtonColor=false}) Rd(b,6)
    local p=N("ScrollingFrame",content,{Size=U(1,0,1,0),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,CanvasSize=U(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,Visible=false})
    N("UIListLayout",p,{Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder}) N("UIPadding",p,{PaddingTop=UDim.new(0,8),PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,10),PaddingBottom=UDim.new(0,8)})
    pages[n],tabs[n]=p,b b.MouseButton1Click:Connect(function() selectTab(n) end) return p
end
local function Row(pg,h) local r=N("Frame",pg,{LayoutOrder=nx(),Size=U(1,0,0,h),BackgroundColor3=C(28,28,38),BorderSizePixel=0}) Rd(r,7) return r end
local function Lb(p,t,x,w) return N("TextLabel",p,{Position=U(0,x,0,0),Size=U(0,w,1,0),BackgroundTransparency=1,Text=t,Font=GB,TextSize=13,TextColor3=W,TextXAlignment=Enum.TextXAlignment.Left}) end
local function Sec(pg,t) N("TextLabel",pg,{LayoutOrder=nx(),Size=U(1,0,0,20),BackgroundTransparency=1,Text=t,Font=GBL,TextSize=12,TextColor3=C(255,200,0),TextXAlignment=Enum.TextXAlignment.Left}) end
local function Toggle(pg,name,key,cb)
    local r=Row(pg,32) Lb(r,name,10,230)
    local sw=N("TextButton",r,{AnchorPoint=V2(1,.5),Position=U(1,-10,.5,0),Size=F(40,20),Text="",AutoButtonColor=false}) Rd(sw,10)
    local kn=N("Frame",sw,{AnchorPoint=V2(.5,.5),Size=F(16,16),BackgroundColor3=W,BorderSizePixel=0}) Rd(kn,8)
    local function ref(anim) local v=S[key] local t=TweenInfo.new(anim and .15 or 0)
        TS:Create(sw,t,{BackgroundColor3=v and C(40,170,90) or C(70,70,88)}):Play() TS:Create(kn,t,{Position=v and U(1,-10,.5,0) or U(0,10,.5,0)}):Play() end
    ref(false)
    sw.MouseButton1Click:Connect(function() S[key]=not S[key] ref(true) if cb then cb(S[key]) end end)
end
local function Slider(pg,name,key,mn,mx,sfx)
    local r=Row(pg,48) local lb=Lb(r,"",10,260) lb.Size=U(0,260,0,26)
    local bar=N("Frame",r,{Position=U(0,10,0,30),Size=U(1,-20,0,10),BackgroundColor3=C(45,45,60),BorderSizePixel=0}) Rd(bar,5)
    local fill=N("Frame",bar,{Size=U((S[key]-mn)/(mx-mn),0,1,0),BackgroundColor3=C(255,200,0),BorderSizePixel=0}) Rd(fill,5)
    local function txt() lb.Text=name..": "..S[key]..(sfx or "") end txt()
    local function set(x) local a=math.clamp((x-bar.AbsolutePosition.X)/bar.AbsoluteSize.X,0,1) S[key]=math.floor(mn+(mx-mn)*a+.5) fill.Size=U(a,0,1,0) txt() end
    local d=false
    bar.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then d=true set(i.Position.X) end end)
    on(UIS.InputChanged,function(i) if d and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then set(i.Position.X) end end)
    on(UIS.InputEnded,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then d=false end end)
end
local function Button(pg,text,cb,col)
    local b=N("TextButton",pg,{LayoutOrder=nx(),Size=U(1,0,0,32),BackgroundColor3=col or C(40,40,56),Text=text,Font=GB,TextSize=13,TextColor3=W,AutoButtonColor=true}) Rd(b,7)
    b.MouseButton1Click:Connect(function() cb(b) end) return b
end
local function Keybind(pg,name)
    local r=Row(pg,32) Lb(r,name,10,200)
    local b=N("TextButton",r,{AnchorPoint=V2(1,.5),Position=U(1,-10,.5,0),Size=F(120,22),BackgroundColor3=C(45,45,62),Text=S.Key.Name,Font=GB,TextSize=12,TextColor3=W,AutoButtonColor=false}) Rd(b,6)
    b.MouseButton1Click:Connect(function()
        if listening then return end listening=true b.Text="Nhấn một phím..."
        local c c=UIS.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.Keyboard then S.Key=i.KeyCode b.Text=i.KeyCode.Name listening=false c:Disconnect() end end)
    end)
end

-- ===== NỘI DUNG CÁC TAB =====
local tA,tE,tP,tS=Tab("Aimbot"),Tab("ESP"),Tab("Người chơi"),Tab("Cài đặt")
Sec(tA,"AIMBOT")
Toggle(tA,"Bật Aimbot","Aim") Toggle(tA,"Giữ chuột phải mới nhắm","Hold") Toggle(tA,"Hiện vòng FOV","ShowFov")
Toggle(tA,"Không nhắm xuyên tường","Wall") Toggle(tA,"Bỏ qua đồng đội","Team") Toggle(tA,"Nhắm vào đầu","Head")
Slider(tA,"Tốc độ aimbot","Speed",1,100) Slider(tA,"Kích thước vòng FOV","Fov",30,500)
Sec(tE,"ESP NGƯỜI CHƠI")
Toggle(tE,"Bật ESP người chơi","Esp") Toggle(tE,"Viền sáng xuyên tường","EsHl") Toggle(tE,"Hiện tên","EsName") Toggle(tE,"Thông tin trang bị (Lv, trái, vũ khí)","EsInfo")
Toggle(tE,"Dây chỉ tới người chơi","Trace")
Button(tE,"Vị trí dây: Dưới màn hình",function(b) S.TraceTop=not S.TraceTop b.Text="Vị trí dây: "..(S.TraceTop and "Trên màn hình" or "Dưới màn hình") end)
Sec(tE,"ESP TRÁI ÁC QUỶ") Toggle(tE,"Bật ESP trái","Fruit")
Sec(tP,"CHẠY NHANH") Toggle(tP,"Bật chạy nhanh","Run") Slider(tP,"Tốc độ chạy","RunSpeed",1,100)
Sec(tP,"NHẢY CAO") Toggle(tP,"Bật nhảy cao","Jump") Slider(tP,"Sức nhảy","JumpPow",50,300)
Sec(tS,"MENU") Keybind(tS,"Phím ẩn/hiện menu")
Sec(tS,"HIỆU NĂNG") Toggle(tS,"Giảm đồ họa (fix lag)","Boost",function(v) if v then runBoost(0) end end)
Button(tS,"Gỡ hub (tắt toàn bộ)",function() unload() end,C(150,45,45))
N("TextLabel",tS,{LayoutOrder=nx(),Size=U(1,0,0,18),BackgroundTransparency=1,Font=GB,TextSize=11,TextColor3=C(140,140,155),Text="BY MAKE PK SHOP | BY: Hiếu nguyễn"})
selectTab("Aimbot")
on(UIS.InputBegan,function(i,gp) if not gp and not listening and i.KeyCode==S.Key then main.Visible=not main.Visible end end)

-- ===== AIMBOT =====
local rp=RaycastParams.new() rp.FilterType=Enum.RaycastFilterType.Exclude
local function getTarget()
    local cam,m=workspace.CurrentCamera,UIS:GetMouseLocation()
    local best,tgt=S.Fov,nil
    for _,p in ipairs(Players:GetPlayers()) do if p~=lp then
        local ch=p.Character local hm=ch and ch:FindFirstChildOfClass("Humanoid") local pt=ch and ch:FindFirstChild(S.Head and "Head" or "HumanoidRootPart")
        if pt and hm and hm.Health>0 and not(S.Team and p.Team and p.Team==lp.Team) then
            local sp,vis=cam:WorldToViewportPoint(pt.Position)
            if vis then
                local d=(V2(sp.X,sp.Y)-m).Magnitude
                if d<best then
                    local ok=true
                    if S.Wall then rp.FilterDescendantsInstances={lp.Character,ch} ok=workspace:Raycast(cam.CFrame.Position,pt.Position-cam.CFrame.Position,rp)==nil end
                    if ok then best,tgt=d,pt end
                end
            end
        end
    end end
    return tgt
end

-- ===== ESP: viền + nhãn + dây =====
local PE,FE,TR={}, {}, {}
local function kill(t,k) local e=t[k] if e then if e.hl then e.hl:Destroy() end if e.bb then e.bb:Destroy() end t[k]=nil end end
local function tag(parent,w,h,off,col)
    local bb=N("BillboardGui",parent,{Adornee=parent,AlwaysOnTop=true,Size=F(w,h),StudsOffset=Vector3.new(0,off,0)})
    local tx=N("TextLabel",bb,{Size=U(1,0,1,0),BackgroundTransparency=1,Font=GB,TextSize=12,TextColor3=col,TextStrokeTransparency=0,TextYAlignment=Enum.TextYAlignment.Bottom})
    return bb,tx
end
local function info(p,ch)
    local t={} local d=p:FindFirstChild("Data")
    if d then
        local lv,fr,rc=d:FindFirstChild("Level"),d:FindFirstChild("Fruit"),d:FindFirstChild("Race")
        local s="" if lv then s="Lv "..tostring(lv.Value) end
        if rc and tostring(rc.Value)~="" then s=s..(s~="" and " | " or "")..tostring(rc.Value) end
        if s~="" then t[#t+1]=s end
        if fr and tostring(fr.Value)~="" then t[#t+1]="Trái: "..tostring(fr.Value) end
    end
    local tool=ch:FindFirstChildOfClass("Tool") if tool then t[#t+1]="Cầm: "..tool.Name end
    return table.concat(t,"\n")
end
local function updPlayers()
    local root=lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
    for _,p in ipairs(Players:GetPlayers()) do if p~=lp then
        local ch=p.Character local hd=ch and ch:FindFirstChild("Head") local hm=ch and ch:FindFirstChildOfClass("Humanoid")
        local e=PE[p]
        if S.Esp and hd and hm and hm.Health>0 then
            if e and e.ch~=ch then kill(PE,p) e=nil end
            if not e then
                local hl=N("Highlight",ch,{Adornee=ch,FillColor=C(255,60,60),FillTransparency=.6,OutlineColor=W,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop})
                local bb,tx=tag(hd,190,80,2.6,W)
                e={hl=hl,bb=bb,tx=tx,ch=ch} PE[p]=e
            end
            e.hl.Enabled=S.EsHl
            local parts={} if S.EsName then parts[#parts+1]=p.Name end
            if S.EsInfo then local ok,s=pcall(info,p,ch) if ok and s~="" then parts[#parts+1]=s end end
            parts[#parts+1]="["..(root and math.floor((hd.Position-root.Position).Magnitude) or 0).."m | "..math.floor(hm.Health).." HP]"
            e.tx.Text=table.concat(parts,"\n")
        else kill(PE,p) end
    end end
    for p in pairs(PE) do if not p.Parent then kill(PE,p) end end
end
local function updFruit()
    local root=lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
    if S.Fruit then for _,v in ipairs(workspace:GetChildren()) do
        if v.Name:find("Fruit") then local h=v:FindFirstChild("Handle") if h then
            local e=FE[v]
            if not e then
                local hl=N("Highlight",v,{Adornee=v,FillColor=C(255,200,0),FillTransparency=.5,OutlineColor=W,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop})
                local bb,tx=tag(h,170,40,2,C(255,220,60))
                e={hl=hl,bb=bb,tx=tx} FE[v]=e
            end
            e.tx.Text=v.Name.."\n["..(root and math.floor((h.Position-root.Position).Magnitude) or 0).."m]"
        end end
    end end
    for v in pairs(FE) do if not S.Fruit or v.Parent~=workspace then kill(FE,v) end end
end
task.spawn(function() while alive and task.wait(.3) do pcall(updPlayers) pcall(updFruit) end end)

local function drawTracers()
    for _,l in pairs(TR) do l.Visible=false end
    if not(S.Esp and S.Trace) then return end
    local cam=workspace.CurrentCamera local vs=cam.ViewportSize local o=V2(vs.X/2,S.TraceTop and 0 or vs.Y)
    for _,p in ipairs(Players:GetPlayers()) do if p~=lp then
        local ch=p.Character local hrp=ch and ch:FindFirstChild("HumanoidRootPart") local hm=ch and ch:FindFirstChildOfClass("Humanoid")
        if hrp and hm and hm.Health>0 then
            local sp=cam:WorldToViewportPoint(hrp.Position) local t=V2(sp.X,sp.Y)
            if sp.Z<0 then t=o-(t-o) end
            local l=TR[p] if not l then l=N("Frame",g,{AnchorPoint=V2(.5,.5),BorderSizePixel=0,BackgroundColor3=C(255,70,70),ZIndex=3}) TR[p]=l end
            local d=t-o l.Size=F(d.Magnitude,1.6) l.Position=F((o.X+t.X)/2,(o.Y+t.Y)/2) l.Rotation=math.deg(math.atan2(d.Y,d.X)) l.Visible=true
        end
    end end
    for p,l in pairs(TR) do if not p.Parent then l:Destroy() TR[p]=nil end end
end

pcall(function() RS:UnbindFromRenderStep("PKShopAim") end)
RS:BindToRenderStep("PKShopAim",Enum.RenderPriority.Camera.Value+1,function()
    local m=UIS:GetMouseLocation()
    circ.Visible=S.Aim and S.ShowFov circ.Size=F(S.Fov*2,S.Fov*2) circ.Position=F(m.X,m.Y)
    if S.Aim and (not S.Hold or UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)) then
        local t=getTarget()
        if t then local cam=workspace.CurrentCamera cam.CFrame=cam.CFrame:Lerp(CFrame.new(cam.CFrame.Position,t.Position),math.clamp(S.Speed/100,.02,1)) end
    end
    pcall(drawTracers)
end)

-- ===== CHẠY NHANH + NHẢY CAO =====
local orig,wasRun,wasJump,lastHm={}, false,false,nil
on(RS.Heartbeat,function()
    local hm=lp.Character and lp.Character:FindFirstChildOfClass("Humanoid") if not hm then return end
    if hm~=lastHm then lastHm=hm orig[hm]={ws=hm.WalkSpeed,jp=hm.JumpPower} wasRun,wasJump=false,false end
    if S.Run then hm.WalkSpeed=S.RunSpeed wasRun=true elseif wasRun then hm.WalkSpeed=orig[hm].ws wasRun=false end
    if S.Jump then hm.UseJumpPower=true hm.JumpPower=S.JumpPow wasJump=true elseif wasJump then hm.JumpPower=orig[hm].jp wasJump=false end
end)

-- ===== GIẢM ĐỒ HỌA / FIX LAG =====
local boosted=false
runBoost=function(delay)
    if boosted then return end boosted=true
    task.spawn(function()
        local Tr=workspace.Terrain
        pcall(function() settings().Rendering.QualityLevel=Enum.QualityLevel.Level01 end)
        pcall(function() UserSettings():GetService("UserGameSettings").SavedQualityLevel=Enum.SavedQualityLevel.QualityLevel1 end)
        pcall(function() sethiddenproperty(Li,"Technology",Enum.Technology.Compatibility) end)
        pcall(function() sethiddenproperty(Tr,"Decoration",false) end)
        pcall(function() Li.GlobalShadows=false Li.FogEnd=9e9 Li.FogStart=9e9 end)
        pcall(function() Tr.WaterWaveSize=0 Tr.WaterWaveSpeed=0 Tr.WaterReflectance=0 end)
        local function fx(v) if not S.Boost then return end pcall(function()
            if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") or v:IsA("PostEffect") then v.Enabled=false
            elseif v:IsA("BasePart") then v.Material=Enum.Material.SmoothPlastic v.Reflectance=0 v.CastShadow=false
            elseif v:IsA("Decal") or v:IsA("Texture") then v.Transparency=1
            elseif v:IsA("Atmosphere") then v.Density=0 v.Haze=0
            elseif v:IsA("Explosion") then v.Visible=false v.BlastPressure=1 v.BlastRadius=1 end
        end) end
        on(Li.DescendantAdded,fx) on(workspace.DescendantAdded,fx)
        if delay>0 then task.wait(delay) end
        local d=0 for _,r in ipairs({Li,workspace}) do for _,v in ipairs(r:GetDescendants()) do if not alive then return end fx(v) d+=1 if d%150==0 then task.wait(.03) end end end
    end)
end
if S.Boost then runBoost(8) end

-- ===== RGB + GỠ HUB =====
on(RS.RenderStepped,function()
    local c=Color3.fromHSV(os.clock()%4/4,1,1) cs.Color=c
    for _,o in ipairs(acc) do if o:IsA("UIStroke") then o.Color=c elseif o:IsA("TextLabel") then o.TextColor3=c else o.BackgroundColor3=c end end
end)
unload=function()
    alive=false
    pcall(function() RS:UnbindFromRenderStep("PKShopAim") end)
    for _,c in ipairs(conns) do pcall(function() c:Disconnect() end) end
    for p in pairs(PE) do kill(PE,p) end for v in pairs(FE) do kill(FE,v) end
    pcall(function() local hm=lp.Character:FindFirstChildOfClass("Humanoid") local o=orig[hm] if o then hm.WalkSpeed=o.ws hm.JumpPower=o.jp end end)
    g:Destroy() getgenv().PKHubUnload=nil
end
getgenv().PKHubUnload=unload
