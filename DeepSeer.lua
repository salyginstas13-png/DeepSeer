local P,RS,L,U,HS,Re,VU=game:GetService("Players"),game:GetService("RunService"),game:GetService("Lighting"),game:GetService("UserInputService"),game:GetService("HttpService"),game:GetService("ReplicatedStorage"),game:GetService("VirtualUser")
local LP=P.LocalPlayer
local VM=game:FindFirstChild("VirtualInputManager")
local CG=game:GetService("CoreGui")
local V2,V3,U2,US,C3,CF,CN,MF,MC,IP,PR,TI=Vector2.new,Vector3.new,UDim2.fromOffset,UDim2.fromScale,Color3.fromRGB,CFrame.new,Color3.new,math.floor,math.clamp,ipairs,pairs,table.insert
local CFG={skillCheck={key=Enum.KeyCode.Space,cooldown=.15,keys={"skill","check","skillcheck","parry","block","dodge"},sizeMin=24,sizeMax=700},parry={key=Enum.KeyCode.Q,cooldown=.15,keys={"parry","block","counter","deflect","window"},sizeMin=24,sizeMax=700}}
local st={espBox=true,espNames=true,espHealth=true,espDistance=true,espLines=false,espGenBox=false,espGenLines=false,espMaxDist=500,espColor=CN(1,1,1),lineColor=CN(1,1,1),genColor=C3(255,200,60),genLineColor=C3(255,200,60),autoParry=false,autoSkillCheck=false}
local hp=LP:WaitForChild("PlayerGui")
local function mk(c,p,r)local i=Instance.new(c)for k,v in pairs(p)do i[k]=v end if r then i.Parent=r end return i end
local SG=mk("ScreenGui",{Name="ProHub_Simple",ResetOnSpawn=false,IgnoreGuiInset=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},hp)
local panel=mk("Frame",{Name="Panel",Size=U2(260,340),Position=U2(20,20),BackgroundColor3=C3(10,10,14),BorderSizePixel=0},SG)
mk("UICorner",{CornerRadius=UDim.new(0,8)},panel)
mk("UIStroke",{Color=C3(40,40,50),Thickness=1},panel)
local title=mk("TextLabel",{Size=U2(260,28),BackgroundTransparency=1,Text="ProHub VD",TextColor3=C3(255,255,255),Font=Enum.Font.GothamBold,TextSize=14},panel)
local drag,ds,dp=false,nil,nil
title.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=true ds=i.Position dp=panel.Position end end)
U.InputChanged:Connect(function(i)if drag and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then local d=i.Position-ds panel.Position=U2(dp.X+d.X,dp.Y+d.Y)end end)
U.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=false end end)
local scroll=mk("ScrollingFrame",{Size=U2(260,312),Position=U2(0,28),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,CanvasSize=U2(0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y},panel)
local y=0
local function addRow(name,get,set)
local row=mk("Frame",{Size=U2(240,24),Position=U2(10,y),BackgroundTransparency=1},scroll);y=y+26
local cb=mk("TextButton",{Size=U2(18,18),Position=U2(0,3),BackgroundColor3=C3(30,30,38),BorderSizePixel=0,Text="",AutoButtonColor=false},row)
mk("UICorner",{CornerRadius=UDim.new(0,4)},cb)
local chk=mk("Frame",{Size=U2(10,10),Position=U2(4,4),BackgroundColor3=CN(1,1,1),BorderSizePixel=0,Visible=get()},cb)
mk("UICorner",{CornerRadius=UDim.new(0,2)},chk)
mk("TextLabel",{Size=U2(210,24),Position=U2(26,0),BackgroundTransparency=1,Text=name,TextColor3=C3(230,230,240),Font=Enum.Font.Gotham,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left},row)
cb.MouseButton1Click:Connect(function()local n=not get()set(n)chk.Visible=n end)
end
local function addSlider(name,get,set,mn,mx)
local row=mk("Frame",{Size=U2(240,40),Position=U2(10,y),BackgroundTransparency=1},scroll);y=y+42
local lb=mk("TextLabel",{Size=U2(240,16),BackgroundTransparency=1,Text=name..": "..tostring(get()),TextColor3=C3(230,230,240),Font=Enum.Font.Gotham,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left},row)
local bar=mk("Frame",{Size=U2(230,6),Position=U2(0,22),BackgroundColor3=C3(30,30,38),BorderSizePixel=0},row)
mk("UICorner",{CornerRadius=UDim.new(0,3)},bar)
local fill=mk("Frame",{Size=U2(230*((get()-mn)/(mx-mn)),6),BackgroundColor3=CN(1,1,1),BorderSizePixel=0},bar)
mk("UICorner",{CornerRadius=UDim.new(0,3)},fill)
bar.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
local function upd(pos)local rel=MC((pos.X-bar.AbsolutePosition.X)/bar.AbsoluteSize.X,0,1)local val=mn+(mx-mn)*rel set(val)lb.Text=name..": "..tostring(MF(val))fill.Size=U2(230*rel,6)end
upd(i.Position)
local c1,c2
c1=U.InputChanged:Connect(function(x)if x.UserInputType==Enum.UserInputType.MouseMovement or x.UserInputType==Enum.UserInputType.Touch then upd(x.Position)end end)
c2=U.InputEnded:Connect(function(x)if x.UserInputType==Enum.UserInputType.MouseButton1 or x.UserInputType==Enum.UserInputType.Touch then c1:Disconnect()c2:Disconnect()end end)
end end)
end
addRow("ESP Box",function()return st.espBox end,function(v)st.espBox=v end)
addRow("ESP Names",function()return st.espNames end,function(v)st.espNames=v end)
addRow("ESP Health",function()return st.espHealth end,function(v)st.espHealth=v end)
addRow("ESP Distance",function()return st.espDistance end,function(v)st.espDistance=v end)
addRow("ESP Lines",function()return st.espLines end,function(v)st.espLines=v end)
addRow("Gen ESP Box",function()return st.espGenBox end,function(v)st.espGenBox=v end)
addRow("Gen ESP Lines",function()return st.espGenLines end,function(v)st.espGenLines=v end)
addSlider("ESP Max Dist",function()return st.espMaxDist end,function(v)st.espMaxDist=v end,50,2000)
addRow("Auto Parry",function()return st.autoParry end,function(v)st.autoParry=v end)
addRow("Auto Skill Check",function()return st.autoSkillCheck end,function(v)st.autoSkillCheck=v end)
scroll.CanvasSize=U2(0,y)
local EG=mk("ScreenGui",{Name="ProHubEspOverlay",ResetOnSpawn=false,IgnoreGuiInset=true},hp)
local EF,LF=mk("Folder",{Name="Boxes"},EG),mk("Folder",{Name="Lines"},EG)
local ee,le=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"})
local function gr(c)return c and(c:FindFirstChild"HumanoidRootPart"or c:FindFirstChild"Torso"or c:FindFirstChild"UpperTorso"or c:FindFirstChildWhichIsA"BasePart")end
local function fin(x)return type(x)=="number"and x==x and x~=math.huge and x~=-math.huge end
local function v3ok(v)return typeof(v)=="Vector3"and fin(v.X)and fin(v.Y)and fin(v.Z)end
local CL={{V2(0,0),US(0,0),true},{V2(0,0),US(0,0),false},{V2(1,0),US(1,0),true},{V2(1,0),US(1,0),false},{V2(0,1),US(0,1),true},{V2(0,1),US(0,1),false},{V2(1,1),US(1,1),true},{V2(1,1),US(1,1),false}}
local function ceb(p,n,t)local r=mk("Frame",{Name=n,BackgroundTransparency=1,BorderSizePixel=0,Visible=false,ZIndex=3},p)local f=mk("Frame",{Size=US(1,1),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=3},r)local c={}for i,d in ipairs(CL)do c[i]={f=mk("Frame",{AnchorPoint=d[1],Position=d[2],BorderSizePixel=0,ZIndex=5},r),h=d[3]}end local hb=mk("Frame",{AnchorPoint=V2(1,0),Position=UDim2.new(0,-4,0,0),Size=UDim2.new(0,3,1,0),BackgroundColor3=C3(12,12,16),BackgroundTransparency=.3,BorderSizePixel=0,ZIndex=4},r)local hf=mk("Frame",{AnchorPoint=V2(0,1),Position=US(0,1),Size=US(1,1),BorderSizePixel=0,ZIndex=5},hb)local nl=mk("TextLabel",{AnchorPoint=V2(.5,1),Position=UDim2.new(.5,0,0,-3),Size=U2(180,14),BackgroundTransparency=1,Text=t,TextColor3=CN(1,1,1),TextStrokeColor3=C3(10,10,14),TextStrokeTransparency=.35,Font=Enum.Font.GothamBold,TextSize=10,ZIndex=6},r)local dl=mk("TextLabel",{AnchorPoint=V2(.5,0),Position=UDim2.new(.5,0,1,3),Size=U2(120,13),BackgroundTransparency=1,TextColor3=C3(220,220,230),TextStrokeColor3=C3(10,10,14),TextStrokeTransparency=.35,Font=Enum.Font.GothamBold,TextSize=9,Visible=false,ZIndex=6},r)return{root=r,fill=f,corners=c,hpBg=hb,hpFill=hf,nLbl=nl,dLbl=dl}end
local function ueb(e,x,y,w,h,co,ft,sb,bf,sn,ntx,sd,dtx)e.root.Position,e.root.Size,e.root.Visible,e.fill.BackgroundColor3,e.fill.BackgroundTransparency=U2(x,y),U2(w,h),true,co,ft local s=MC(MF(w*.28),4,16)for _,c in ipairs(e.corners)do c.f.BackgroundColor3,c.f.BackgroundTransparency,c.f.Size=co,0,c.h and U2(s,1.5)or U2(1.5,s)end e.hpBg.Visible=sb if sb then local f=MC(bf,0,1)e.hpFill.Size,e.hpFill.BackgroundColor3=US(1,f),Color3.fromHSV(f*.33,.85,.95)end e.nLbl.Visible=sn if sn then e.nLbl.Text,e.nLbl.TextColor3=ntx end e.dLbl.Visible=sd if sd then e.dLbl.Text=dtx end end
local function utl(l,o,t,co)local d=t-o l.Position,l.Size,l.Rotation,l.BackgroundColor3,l.BackgroundTransparency,l.Visible=U2((o.X+t.X)*.5,(o.Y+t.Y)*.5),U2(d.Magnitude,1),math.deg(math.atan2(d.Y,d.X)),co,0,true end
P.PlayerRemoving:Connect(function(p)if ee[p]then ee[p].root:Destroy()ee[p]=nil end if le[p]then le[p]:Destroy()le[p]=nil end end)
local function dpe(p,cm,cp,o2)local c=p.Character local h,r=c and c:FindFirstChildOfClass"Humanoid",gr(c)local ok=h and h.Health>0 and r and v3ok(r.Position)local di=ok and(r.Position-cp).Magnitude or 9e9 if st.espBox then local e=ee[p]if ok and di<=st.espMaxDist then local hd=c:FindFirstChild"Head"local tS,oT=cm:WorldToViewportPoint((hd and v3ok(hd.Position))and hd.Position+V3(0,.75,0)or r.Position+V3(0,2.7,0))local bS,oB=cm:WorldToViewportPoint(r.Position-V3(0,3,0))if(oT or oB)and tS.Z>.1 and bS.Z>.1 then if not e or not e.root or not e.root.Parent then e=ceb(EF,p.Name.."_ESP",p.DisplayName)ee[p]=e end local bh=math.max(14,math.abs(bS.Y-tS.Y))local bw=math.max(9,bh*.58)ueb(e,(tS.X+bS.X)*.5-bw*.5,math.min(tS.Y,bS.Y),bw,bh,st.espColor,1,st.espHealth,h.Health/math.max(h.MaxHealth,1),st.espNames,p.DisplayName,CN(1,1,1),st.espDistance,MF(di).."M")elseif e and e.root then e.root.Visible=false end elseif e and e.root then e.root.Visible=false end end if st.espLines then local l=le[p]if ok and di<=st.espMaxDist then local sp,oS=cm:WorldToViewportPoint(r.Position)if oS and sp.Z>.1 then if not l or not l.Parent then l=mk("Frame",{Name=p.Name.."_Line",AnchorPoint=V2(.5,.5),BorderSizePixel=0,ZIndex=2},LF)le[p]=l end utl(l,o2,V2(sp.X,sp.Y),st.lineColor)elseif l then l.Visible=false end elseif l then l.Visible=false end end end
local ge,gle,gc={},{},{}
local function nmg(n)local l=n:lower()return l:find("generator",1,true)~=nil or l:find"%f[%a]gen%f[%A]"~=nil end
local function cga()for i,e in pairs(ge)do if e and e.root then e.root:Destroy()end ge[i]=nil end for i,l in pairs(gle)do if l and l.Parent then l:Destroy()end gle[i]=nil end gc={}end
local function p3d(cm,cf,sz,vp)if not v3ok(cf.Position)or not v3ok(sz)then return end if cm:WorldToViewportPoint(cf.Position).Z<=.1 then return end local hx,hy,hz,mnX,mnY,mxX,mxY,ht=sz.X*.5,sz.Y*.5,sz.Z*.5,math.huge,math.huge,-math.huge,-math.huge,false for _,s in ipairs({{-1,-1,-1},{-1,-1,1},{-1,1,-1},{-1,1,1},{1,-1,-1},{1,-1,1},{1,1,-1},{1,1,1}})do local p=cm:WorldToViewportPoint(cf:PointToWorldSpace(V3(s[1]*hx,s[2]*hy,s[3]*hz)))if p.Z>.2 then ht=true mnX=math.min(mnX,p.X)mxX=math.max(mxX,p.X)mnY=math.min(mnY,p.Y)mxY=math.max(mxY,p.Y)end end if not ht or mxX<0 or mnX>vp.X or mxY<0 or mnY>vp.Y then return end local w,h=math.max(12,mxX-mnX),math.max(12,mxY-mnY)if w>vp.X*1.5 or h>vp.Y*1.5 then return end return(mnX+mxX)*.5-w*.5,(mnY+mxY)*.5-h*.5,w,h end
local function dge(cm,cp,vp,o2)for x,it in pairs(gc)do local cf,sz=it.cf,it.size local d=(cf.Position-cp).Magnitude if st.espGenBox then local px,py,pw,ph=p3d(cm,cf,sz,vp)local e=ge[x]if px then if not e or not e.root or not e.root.Parent then e=ceb(EF,x.Name.."_Gen",it.label)ge[x]=e end ueb(e,px,py,pw,ph,st.genColor,1,false,0,true,it.label,CN(1,1,1),st.espDistance,tostring(MF(d)).."M")elseif e and e.root then e.root.Visible=false end end if st.espGenLines then local l=gle[x]local sp,oS=cm:WorldToViewportPoint(cf.Position)if oS and sp.Z>.1 then if not l or not l.Parent then l=mk("Frame",{Name=x.Name.."_GenLine",AnchorPoint=V2(.5,.5),BorderSizePixel=0,ZIndex=2},LF)gle[x]=l end utl(l,o2,V2(sp.X,sp.Y),st.genLineColor)elseif l then l.Visible=false end end end end
local lastPress={skillCheck=0,parry=0}
local function pressKey(k)
if VM then
VM:SendKeyEvent(true,k,false,game)
task.delay(.03,function()if VM then VM:SendKeyEvent(false,k,false,game)end end)
else
pcall(function()VU:CaptureController()VU:ClickButton1(V2(0,0))end)
end
end
local function match(o,list)
local s=(o.Name.." "..(o:IsA("TextLabel")and o.Text or"").." "..(o:IsA("TextButton")and o.Text or"")):lower()
for _,w in ipairs(list)do if s:find(w,1,true)then return true end end
return false
end
local function fire(kind)
local now=tick()
if now-lastPress[kind]<CFG[kind].cooldown then return end
lastPress[kind]=now
pressKey(CFG[kind].key)
end
local function onVisible(o,kind)
if not o or not o.Visible then return end
if not o:IsA("GuiObject") then return end
if o.AbsoluteSize.Magnitude<CFG[kind].sizeMin or o.AbsoluteSize.Magnitude>CFG[kind].sizeMax then return end
if not match(o,CFG[kind].keys) then return end
if not ((o.BackgroundTransparency<1) or (o:IsA("TextLabel")and o.Text~="") or o:IsA("ImageLabel")) then return end
if kind=="skillCheck" and st.autoSkillCheck then fire("skillCheck")end
if kind=="parry" and st.autoParry then fire("parry")end
end
for _,root in ipairs({hp,CG})do
pcall(function()
root.DescendantAdded:Connect(function(o)
if o:IsA("GuiObject") then
task.defer(function()
if o.Parent and o.Visible then
onVisible(o,"skillCheck")
onVisible(o,"parry")
end
end)
end
end)
end)
pcall(function()
for _,o in ipairs(root:GetDescendants())do
if o:IsA("GuiObject") then
pcall(function()
o:GetPropertyChangedSignal("Visible"):Connect(function()
if o.Visible then
onVisible(o,"skillCheck")
onVisible(o,"parry")
end
end)
end)
end
end
end)
end
for _,root in ipairs({workspace,Re})do
pcall(function()
root.DescendantAdded:Connect(function(o)
pcall(function()
o.AttributeChanged:Connect(function(name)
local v=o:GetAttribute(name)
if v==true then
local s=name:lower()
if (s:find("skill")or s:find("check"))and st.autoSkillCheck then fire("skillCheck")end
if (s:find("parry")or s:find("block"))and st.autoParry then fire("parry")end
end
end)
end)
end)
end)
end
local al=true
RS.RenderStepped:Connect(function()
if not al then return end
local cm=workspace.CurrentCamera
if not cm then return end
local vp=cm.ViewportSize
if vp.X<=0 or vp.Y<=0 then return end
local cp,o2=cm.CFrame.Position,V2(vp.X*.5,vp.Y)
if st.espBox or st.espLines then
for _,p in ipairs(P:GetPlayers())do if p~=LP then dpe(p,cm,cp,o2)end end
end
if st.espGenBox or st.espGenLines then
if not gc or #gc==0 or (tick()%1<0.02) then
local nc={}
for _,x in ipairs(workspace:GetDescendants())do
if x:IsA"Model" or x:IsA"BasePart" then
if nmg(x.Name) then
local cf,sz
if x:IsA"Model" then
local ok,bc,bs=pcall(function()return x:GetBoundingBox()end)
if ok and typeof(bc)=="CFrame" and v3ok(bs)then cf,sz=bc,bs end
else
cf,sz=x.CFrame,x.Size
end
if cf and sz then nc[x]={cf=cf,size=sz,label=x.Name}end
end
end
end
gc=nc
end
dge(cm,cp,vp,o2)
else
cga()
end
end)
_G.ProHubCleanup=function()al=false SG:Destroy() EG:Destroy() end
print("ProHub VD loaded")
