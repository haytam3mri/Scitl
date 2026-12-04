--!nonstrict
local CSn_,NSn_,TIn_=ColorSequence.new,NumberSequence.new,TweenInfo.new
local ES_,UT_,TXA_,ED_,KC_,SO_,AS_=Enum.EasingStyle,Enum.UserInputType,Enum.TextXAlignment,Enum.EasingDirection,Enum.KeyCode,Enum.SortOrder,Enum.AutomaticSize
local UO,UN,US,V2,M,UD,NK=UDim2.fromOffset,UDim2.new,UDim2.fromScale,Vector2.new,Color3.fromRGB,UDim.new,NumberSequenceKeypoint.new
local Players=game:GetService("Players")
local TwS_=game:GetService("TweenService")
local UIS_=game:GetService("UserInputService")
local RS_=game:GetService("RunService")
local Stats=game:GetService("Stats")
local TeleportService=game:GetService("TeleportService")
local GuiService=game:GetService("GuiService")
local CP_=game:GetService("ContentProvider")
local HttpService=game:GetService("HttpService")
local CollectionService=game:GetService("CollectionService")
local Workspace=game:GetService("Workspace")
local Lighting=game:GetService("Lighting")
local CoreGui=nil
pcall(function() CoreGui=game:GetService("CoreGui") end)
if not game:IsLoaded() then game.Loaded:Wait() end
local player=Players.LocalPlayer
while not player do task.wait() player=Players.LocalPlayer end
local da=player:WaitForChild("PlayerGui")
local eF=(getgenv and getgenv()) or _G
if eF.RSB_Unload then pcall(eF.RSB_Unload) end
local cP="RSB_Hub_v3.json"
local O={}
do
local ok,raw=pcall(function() return isfile and isfile(cP) and readfile(cP) end)
if ok and type(raw)=="string" then
local gc,data=pcall(function() return HttpService:JSONDecode(raw) end)
if gc and type(data)=="table" then O=data end
end
end
local b3=false
local function W()
if b3 or not writefile then return end
b3=true
task.delay(0.6,function()
b3=false
pcall(function() writefile(cP,HttpService:JSONEncode(O)) end)
end)
end
local function dY()
local ok,hui=pcall(function() return gethui and gethui() end)
if ok and typeof(hui)=="Instance" then return hui end
if CoreGui then
local gc=pcall(function()
local t=Instance.new("Folder")
t.Parent=CoreGui
t:Destroy()
end)
if gc then return CoreGui end
end
return da
end
local cq="4.5.0"
local dZ="RSB"
local fd={"72152007370983","133823543323248","120898844916676","77910643577386"}
local bo=nil
local aW=V2(570,345)
local fe=V2(760,460)
local function ck()
return Workspace.CurrentCamera or Workspace:WaitForChild("Camera",5)
end
local j={
Accent=M(255,128,24),
Text=M(255,255,255),
Sub=M(208,208,222),
Glass=M(30,30,38),
Face=M(66,66,78),
Base=M(16,16,20),
Track=M(70,70,80),
Good=M(52,211,120),
Warn=M(255,196,61),
Bad=M(255,84,84),
White=Color3.new(1,1,1),
Black=Color3.new(0,0,0),
Dark=M(18,18,22),
}
local cv={
Orange=M(255,128,24),
Gold=M(255,205,84),
Cyan=M(64,210,255),
Violet=M(165,125,255),
Rose=M(255,99,146),
Emerald=M(46,213,142),
Ruby=M(235,64,64),
}
local et,N,bN,FONT_M=Enum.Font.GothamMedium,Enum.Font.GothamBold,Enum.Font.Gotham,Enum.Font.RobotoMono
local D={
open=true,maximized=false,reduceMotion=false,notifications=true,notifDuration=3.5,
userScale=1,currentTab=nil,toggleKey=KC_.RightShift,
}
do
if cv[O.accent] then j.Accent=cv[O.accent] end
D.userScale=({Compact=0.8,Normal=0.9,Full=1})[O.size] or 1
if type(O.notifications)=="boolean" then D.notifications=O.notifications end
D.notifDuration=({Short=2.2,Normal=3.5,Long=6})[O.notifLen] or 3.5
if type(O.reduceMotion)=="boolean" then D.reduceMotion=O.reduceMotion end
if type(O.key)=="string" then
local ok,kc=pcall(function() return Enum.KeyCode[O.key] end)
if ok and kc then D.toggleKey=kc end
end
end
D.minimized,D.portrait=false,nil
local fB={}
local function Q(c) table.insert(fB,c) return c end
local function aB(fn,...)
if not fn then return end
local ok,err=pcall(fn,...)
if not ok then warn("[RSB] "..tostring(err)) end
end
local cH={}
local function J(fn)
aB(fn,j.Accent)
table.insert(cH,fn)
end
local function eX(c)
j.Accent=c
for _,fn in cH do aB(fn,c) end
end
local KMt={BT="BackgroundTransparency",BC="BackgroundColor3",Po="Position",TT="TextTransparency",GT="GroupTransparency",IT="ImageTransparency",TC="TextColor3"}
local function tw(cR,time,dq,style,dl)
local t=D.reduceMotion and math.min(time,0.08) or time
local q={}
for k,v in dq do q[KMt[k] or k]=v end
local fz=TwS_:Create(cR,TIn_(t,style or ES_.Quint,dl or ED_.Out),q)
fz:Play()
return fz
end
local KM_={BT="BackgroundTransparency",BC="BackgroundColor3",AP="AnchorPoint",Po="Position",TX="TextXAlignment",TY="TextYAlignment",TC="TextColor3",TT="TextTransparency",TS="TextSize",LO="LayoutOrder",AS="AutomaticSize",TST="TextStrokeTransparency",TSC="TextStrokeColor3",ABC="AutoButtonColor",CD="ClipsDescendants",GT="GroupTransparency",ST="ScaleType",TW="TextWrapped",TTR="TextTruncate",CR="CornerRadius",ASM="ApplyStrokeMode",RT="RichText",IT="ImageTransparency",IC="ImageColor3"}
local function z(gs,dq)
local aU=Instance.new(gs)
if aU:IsA("GuiObject") then aU.BorderSizePixel=0 end
for k,v in dq do
if k~="Parent" then aU[KM_[k] or k]=v end
end
aU.Parent=dq.Parent
return aU
end
local function C(G,r)
return z("UICorner",{CR=UD(0,r),Parent=G})
end
local function stroke(G,L,bM,gx)
return z("UIStroke",{
Color=L,Transparency=bM,Thickness=gx or 1,
ASM=Enum.ApplyStrokeMode.Border,Parent=G,
})
end
local function R(G,c0,c1,gX)
return z("UIGradient",{Color=CSn_(c0,c1),Rotation=gX or 90,Parent=G})
end
local function P(G,fr,size,L,font,gu)
return z("TextLabel",{
BT=1,Text=fr,TS=size or 14,
TC=L or j.Text,Font=font or et,
TX=gu or TXA_.Left,
TTR=Enum.TextTruncate.AtEnd,Parent=G,
})
end
local function aj(G,size,aQ,radius,bM)
local f=z("Frame",{
Size=size,Po=aQ or UN(),BC=j.Glass,
BT=(bM or 0.5)*0.4,Parent=G,
})
C(f,radius or 14)
stroke(f,j.White,0.78,1)
R(f,M(255,255,255),M(190,190,200),90)
local gM=z("Frame",{Name="EdgeLight",Size=UN(1,-24,0,1),Po=UO(12,1),BC=j.White,BT=0.6,Parent=f})
z("UIGradient",{
Transparency=NSn_({NK(0,1),NK(0.5,0),NK(1,1)}),
Parent=gM,
})
return f
end
local bC
do
local function fO(de)
local ok,res=pcall(function() return game:HttpGet(de) end)
if ok and type(res)=="string" and #res>0 then return res end
ok,res=pcall(function() return game:HttpGetAsync(de) end)
if ok and type(res)=="string" and #res>0 then return res end
local gD=(syn and syn.request) or http_request or request or (http and http.request)
if gD then
ok,res=pcall(gD,{Url=de,Method="GET"})
if ok and type(res)=="table" and type(res.Body)=="string" and #res.Body>0 then return res.Body end
end
return nil
end
local fc="https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua"
local c4=nil
do
local gb=false
task.spawn(function()
local f0=fO(fc)
if f0 then
local ok,lib=pcall(function()
local fn=assert(loadstring(f0))
return fn()
end)
if ok and type(lib)=="table" and type(lib.Image)=="function" then
c4=lib
pcall(function() lib.SetIconsType("solar") end)
end
end
gb=true
end)
local t0=os.clock()
while not gb and os.clock()-t0<6 do task.wait(0.05) end
end
local ICON_STYLES={"bold-duotone","bold","linear","broken"}
local INTRO_LOGO=""
local function resolveLogo()
local id=O.logoId or INTRO_LOGO
if type(id)=="string" and id~="" then
return id:find("rbx",1,true) and id or "rbxassetid://"..id
end
local ok,res=pcall(function()
local g=getcustomasset or getsynasset
if isfile and g and isfile("RSB_Logo.png") then return g("RSB_Logo.png") end
end)
return ok and type(res)=="string" and res~="" and res or nil
end
local gr={
home="🏠",user="👤",aim="🎯",esp="👁️",settings="⚙️",info="ℹ️",search="🔍",
close="×",minus="–",scale="↔️",respawn="🔄",rejoin="🔁",power="🔌",
success="✅",warning="⚠️",error="❌",up="🔼",down="🔽",fps="📈",ping="📶",
speed="⚡",jump="⬆️",camera="📷",fly="🕊️",tp="🚀",pin="📍",heart="❤️",kill="💀",
}
local gy={
home={"home-2","home"},user={"user-rounded"},aim={"target"},esp={"eye"},settings={"settings"},
info={"info-circle"},search={"magnifier"},close={"close-circle"},minus={"minus-circle"},
scale={"full-screen"},respawn={"refresh"},rejoin={"restart"},power={"power"},
success={"check-circle"},warning={"danger-triangle"},error={"close-circle"},
up={"arrow-up"},down={"arrow-down"},fps={"chart-2"},ping={"wi-fi-router"},
speed={"bolt"},jump={"double-alt-arrow-up"},camera={"camera"},fly={"airplane"},
tp={"map-arrow-right"},pin={"map-point"},heart={"heart-pulse"},kill={"skull"},
palette={"palette"},team={"users-group-rounded"},npc={"ghost"},wall={"shield-check"},
sticky={"link-round"},tracer={"routing-2"},box={"box-minimalistic"},highlight={"magic-stick-3"},
tag={"tag"},distance={"ruler-angular","ruler"},radar={"radar-2","radar"},clock={"clock-circle"},
fov={"scanner"},strength={"dumbbell-large-minimalistic","bolt"},smooth={"soundwave"},bug={"bug"},
button={"cursor-square"},face={"user-focus"},tool={"case-minimalistic"},touch={"hand-stars"},
priority={"sort-from-top-to-bottom"},walk={"walking-round"},mode={"slider-horizontal"},
follow={"walking-round"},font={"text-field","text"},bell={"bell"},motion={"wind"},
intro={"clapperboard-play","play-circle"},blur={"waterdrop"},keyboard={"keyboard"},
}
local function c8(key)
local list={}
for _,base in gy[key] or {} do
for _,st in ICON_STYLES do table.insert(list,"solar:"..base.."-"..st) end
end
return list
end
local AI={
"enabled power","colour palette","color palette","team team","npc npc","wall wall","sticky sticky",
"marker pin","arrive pin","tracer tracer","origin tracer","box box","highlight highlight","name tag",
"health heart","visible esp","distance distance","hit all radar","range radar","rate speed",
"speed speed","interval clock","jump jump","fly fly","field of view camera","fov fov",
"strength strength","smooth smooth","debug bug","button button","teleport tp","kill kill",
"face face","equip tool","tool tool","touch touch","tap touch","priority priority",
"movement walk","mode mode","part aim","target aim","follow follow","find search","font font",
"size scale","notif bell","motion motion","intro intro","blur blur","key keyboard","esp esp",
}
local function autoIcon(text)
local s=string.lower(text or "")
for _,p in AI do
local a,b=p:match("^(.-) (%S+)$")
if s:find(a,1,true) then return b end
end
end
local aL={}
local function dW(root,c)
local function gC(d)
if d:IsA("ImageLabel") or d:IsA("ImageButton") then d.ImageColor3=c
elseif d:IsA("UIGradient") then d.Color=CSn_(Color3.new(1,1,1)) end
end
gC(root)
for _,d in root:GetDescendants() do gC(d) end
end
local function fg(res)
if typeof(res)=="Instance" then return res end
if type(res)=="table" then
for _,k in {"IconFrame","Frame","Instance","Image","Icon"} do
if typeof(res[k])=="Instance" then return res[k] end
end
end
return nil
end
local function er(root)
local d3=false
local function gz(d)
if d:IsA("ImageLabel") or d:IsA("ImageButton") then
d3=true
return d.Image~=""
end
return false
end
if gz(root) then return true end
for _,d in root:GetDescendants() do
if gz(d) then return true end
end
return not d3
end
local function cm(name,size,L)
local ok,res=pcall(c4.Image,{Icon=name,Colors={L,L},Size=UO(size,size)})
if not ok then return nil end
local root=fg(res)
if not root then return nil end
if not er(root) then root:Destroy() return nil end
return root
end
function bC(G,key,size,L)
size=size or 18
L=L or j.Text
local root
if c4 and aL[key]~=false then
if aL[key] then root=cm(aL[key],size,L) end
if not root then
for _,name in c8(key) do
root=cm(name,size,L)
if root then aL[key]=name break end
end
if not root then aL[key]=false end
end
end
local ed=root~=nil
if ed then
root.Size=UO(size,size)
root.BackgroundTransparency=1
root.AnchorPoint=V2(0.5,0.5)
root.Position=US(0.5,0.5)
root.Parent=G
dW(root,L)
else
root=z("TextLabel",{
Size=UO(size,size),AP=V2(0.5,0.5),Po=US(0.5,0.5),
BT=1,Text=gr[key] or "•",TS=math.max(size-3,8),TC=L,Font=N,Parent=G,
})
end
local sc=z("UIScale",{Parent=root})
return {
Root=root,Scale=sc,
SetColor=function(c) if ed then dW(root,c) else root.TextColor3=c end end,
}
end
end
local function fV(G,size,L)
local d=z("Frame",{
Size=UO(size,size),AP=V2(0.5,0.5),Po=US(0.5,0.5),
Rotation=45,BC=L or j.White,Parent=G,
})
C(d,math.max(2,size//4))
return d
end
local function dc(G,radius,dz)
local dA=fV(G,dz or 14,j.White)
dA.Visible=false
local img=z("ImageLabel",{
Name="Logo",Size=US(1,1),BT=1,Image="",
ST=Enum.ScaleType.Fit,Parent=G,
})
C(img,radius or 10)
task.spawn(function()
local function gS(de)
local ok=false
img.Image=de
pcall(function()
CP_:PreloadAsync({img},function(_,status)
ok=(status==Enum.AssetFetchStatus.Success)
end)
end)
return ok
end
if bo then img.Image=bo return end
for _,id in fd do
for _,gg in {"rbxassetid://%s","rbxthumb://type=Asset&id=%s&w=150&h=150"} do
local de=string.format(gg,id)
if gS(de) then bo=de return end
end
end
img.Visible=false
dA.Visible=true
G.BackgroundTransparency=0
end)
return img
end
local function fQ(G,aQ,L)
local root=z("Frame",{
Size=UO(16,16),AP=V2(0.5,0.5),Po=aQ,BT=1,Parent=G,
})
for _,s in {-1,1} do
local bar=z("Frame",{
Size=UO(9,2),AP=V2(0.5,0.5),Po=UN(0.5,s*3,0.5,0),
Rotation=-s*45,BC=L or j.Sub,Parent=root,
})
C(bar,1)
end
return {Root=root}
end
local function ag()
local c=player.Character
return c and c:FindFirstChildOfClass("Humanoid")
end
local function aJ()
local c=player.Character
return c and c:FindFirstChild("HumanoidRootPart")
end
local bz=dY()
for _,gJ in {da,CoreGui,bz} do
pcall(function()
for _,n in {"AuroraGlassHub","RSB_Hub","RSB_Aim","RSB_Overlay","RSB_TP"} do
local o=gJ:FindFirstChild(n)
if o then o:Destroy() end
end
end)
end
local ek=z("ScreenGui",{
Name="RSB_Hub",ResetOnSpawn=false,IgnoreGuiInset=true,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=100,Parent=bz,
})
local aE={
Montserrat="Montserrat",Gotham="GothamSSm",["Builder Sans"]="BuilderSans",
Nunito="Nunito",Ubuntu="Ubuntu",Roboto="Roboto",
}
local ba=aE[O.font] and O.font or "Montserrat"
local dh,fontRoots={},{}
local function fJ(eU)
local key=ba..eU.Value
local f=dh[key]
if not f then
f=Font.new("rbxasset://fonts/families/"..aE[ba]..".json",eU,Enum.FontStyle.Normal)
dh[key]=f
end
return f
end
local function cI(d)
if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then
pcall(function()
local ff=d.FontFace
if not ff.Family:find("RobotoMono",1,true) then d.FontFace=fJ(ff.Weight) end
end)
end
end
local function co(g)
table.insert(fontRoots,g)
for _,d in g:GetDescendants() do cI(d) end
Q(g.DescendantAdded:Connect(cI))
end
local function fT(name)
if not aE[name] then return end
ba=name
for _,g in fontRoots do
for _,d in g:GetDescendants() do cI(d) end
end
end
co(ek)
local am=z("Frame",{
Name="Window",AP=V2(0.5,0.5),Po=US(0.5,0.5),
Size=UO(aW.X,aW.Y),BT=1,Parent=ek,
})
local bI=z("UIScale",{Parent=am})
for i=1,3 do
local e1=i*7
local s=z("Frame",{
Name="Shadow"..i,Po=UO(-e1,-e1+12),
Size=UN(1,e1*2,1,e1*2),BC=j.Black,
BT=0.55+i*0.12,Parent=am,
})
C(s,22+e1)
end
local bG=z("CanvasGroup",{
Name="Body",Size=US(1,1),BT=1,CD=true,Parent=am,
})
C(bG,22)
local bg=z("Frame",{
Name="Bg",Size=US(1,1),BC=j.White,
BT=0.02,Parent=bG,
})
R(bg,M(44,44,56),M(13,13,18),65)
local fh=z("Frame",{Size=US(1,1),BC=j.White,Parent=bg})
z("UIGradient",{
Transparency=NSn_({NK(0,0.9),NK(0.45,0.97),NK(1,1)}),
Rotation=35,Parent=fh,
})
for _,o in ipairs({
{240,UO(-80,-110),0.94},
{300,UN(1,-170,1,-150),0.95},
}) do
local f8=z("Frame",{Size=UO(o[1],o[1]),Po=o[2],BT=o[3],Parent=bG})
C(f8,o[1]//2)
J(function(c) f8.BackgroundColor3=c end)
TwS_:Create(f8,TIn_(6+o[1]/60,ES_.Sine,ED_.InOut,-1,true),
{Position=o[2]+UO(60,40),BackgroundTransparency=o[3]-0.03}):Play()
end
local f6=z("Frame",{Name="Glow",Size=US(1,1),BT=1,Parent=am})
C(f6,22)
stroke(f6,j.White,0.82,1)
local F,Confirm,Unload,bR
local bS,bk
local UI,Live,Bound={},{},{}
local ab=1
local dU={}
local function bl()
local ok,i=pcall(function() return GuiService:GetGuiInset() end)
return (ok and i and i.Y>0) and i.Y or 40
end
local function eo()
local vp=ck().ViewportSize
return vp.X<vp.Y
end
local function cC()
if D.portrait then
return D.maximized and V2(430,660) or V2(360,560)
end
return D.maximized and fe or aW
end
local function dT()
local vp=ck().ViewportSize
local size=cC()
local gd=vp.Y-bl()-12
local gR=math.min(vp.X*0.94/size.X,gd*0.96/size.Y)
return math.clamp(gR,0.3,1.6)*D.userScale
end
local function ap(fI)
local portrait=eo()
if portrait~=D.portrait then
D.portrait=portrait
if dU.responsive then dU.responsive(portrait) end
end
local size=cC()
local target=UO(size.X,D.minimized and 56 or size.Y)
ab=dT()
if bk and not D.dockMoved then bk.Position=UN(0.5,0,0,bl()+8) end
if not D.dragged then am.Position=UN(0.5,0,0.5,bl()/2) end
if bS then bS.Scale=math.clamp(ab,0.7,1) end
if not D.open then am.Size=target return end
if fI then
tw(am,0.35,{Size=target})
tw(bI,0.3,{Scale=ab})
else
am.Size=target
bI.Scale=ab
end
end
Q(ek:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() ap(true) end))
local function Button3D(G,o)
local aG=o.Variant or "glass"
local radius=o.Radius or 12
local root=z("Frame",{
Name=o.Name or "Button3D",Size=o.Size or UN(1,0,0,46),Po=o.Position or UN(),
AP=o.AnchorPoint or Vector2.zero,BT=1,LO=o.LayoutOrder or 0,Parent=G,
})
local cc=z("Frame",{Size=UN(1,24,1,24),Po=UO(-12,-12),BC=j.Accent,BT=1,Parent=root})
C(cc,radius+12)
local dO=z("Frame",{Size=UN(1,0,1,-4),Po=UO(0,5),BC=j.Black,BT=0.6,Parent=root})
C(dO,radius)
local bj=z("Frame",{Size=UN(1,0,1,-4),Po=UO(0,4),BC=j.Base,Parent=root})
C(bj,radius)
local face=z("Frame",{Size=UN(1,0,1,-4),BC=j.Face,Parent=root})
C(face,radius)
R(face,j.White,M(168,168,178),90)
local gE=stroke(face,j.White,0.75,1)
local gk=stroke(face,j.Accent,1,2)
local fX=z("Frame",{Size=UN(1,-6,0.5,-2),Po=UO(3,2),BC=j.White,Parent=face})
C(fX,math.max(radius-3,4))
z("UIGradient",{
Transparency=NSn_({NK(0,0.82),NK(1,1)}),
Rotation=90,Parent=fX,
})
local dM=(aG=="primary") and j.Dark or j.Text
local aK=z("Frame",{Name="Content",Size=US(1,1),BT=1,Parent=face})
z("UIListLayout",{
FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Center,
VerticalAlignment=Enum.VerticalAlignment.Center,Padding=UD(0,7),SortOrder=SO_.LayoutOrder,Parent=aK,
})
if o.IconKey then
local es=z("Frame",{Size=UO(o.IconSize or 18,o.IconSize or 18),BT=1,LO=1,Parent=aK})
bC(es,o.IconKey,o.IconSize or 18,dM)
end
local cG=P(aK,o.Text or "",o.TextSize or 15,dM,N,TXA_.Center)
cG.AutomaticSize=AS_.X
cG.Size=UN(0,0,1,0)
cG.LayoutOrder=2
local ad=false
local function dj() return aG=="danger" and j.Bad or j.Accent end
local function dP()
if aG=="primary" then return j.Accent
elseif aG=="danger" then return j.Bad end
return ad and j.Accent:Lerp(j.Face,0.55) or j.Face
end
local function fM()
if aG=="primary" then return j.Accent:Lerp(j.White,0.28)
elseif aG=="danger" then return j.Bad:Lerp(j.White,0.22) end
return j.Face:Lerp(j.Accent,0.4)
end
local function fq()
face.BackgroundColor3=dP()
if aG=="primary" then bj.BackgroundColor3=j.Accent:Lerp(j.Black,0.6)
elseif aG=="danger" then bj.BackgroundColor3=j.Bad:Lerp(j.Black,0.6)
else bj.BackgroundColor3=ad and j.Accent:Lerp(j.Black,0.7) or j.Base end
cc.BackgroundColor3=dj()
gk.Color=dj()
end
J(fq)
local a9=z("TextButton",{Size=US(1,1),BT=1,Text="",ABC=false,ZIndex=5,Parent=root})
local function down()
tw(face,0.05,{Po=UO(0,3),BC=fM()})
tw(dO,0.05,{Po=UO(0,4),BT=0.8})
tw(cc,0.06,{BT=0.88})
tw(gk,0.06,{Transparency=0.1})
end
local function up()
tw(face,0.35,{Po=UO(0,0)},ES_.Back)
tw(face,0.4,{BC=dP()},ES_.Quad)
tw(dO,0.2,{Po=UO(0,5),BT=0.6})
tw(cc,0.6,{BT=1},ES_.Quad)
tw(gk,0.5,{Transparency=1},ES_.Quad)
end
a9.MouseButton1Down:Connect(down)
a9.MouseButton1Up:Connect(up)
a9.MouseLeave:Connect(function() up() tw(gE,0.15,{Transparency=0.75}) end)
a9.MouseEnter:Connect(function() tw(gE,0.15,{Transparency=0.5}) end)
a9.Activated:Connect(function() aB(o.Callback) end)
return {
Root=root,Button=a9,
SetText=function(t) cG.Text=t end,
SetActive=function(v) ad=v fq() end,
}
end
local function fL(G)
local canvas=z("CanvasGroup",{Size=US(1,1),BT=1,Visible=false,GT=1,Parent=G})
local scroll=z("ScrollingFrame",{
Size=US(1,1),BT=1,ScrollBarThickness=3,
AutomaticCanvasSize=AS_.Y,CanvasSize=UN(),ScrollingDirection=Enum.ScrollingDirection.Y,Parent=canvas,
})
J(function(c) scroll.ScrollBarImageColor3=c end)
z("UIListLayout",{Padding=UD(0,8),SortOrder=SO_.LayoutOrder,Parent=scroll})
z("UIPadding",{PaddingBottom=UD(0,12),PaddingRight=UD(0,8),PaddingTop=UD(0,2),Parent=scroll})
local fy=0
return {canvas=canvas,scroll=scroll,realScroll=scroll,rows={},nextOrder=function() fy+=1 return fy end}
end
local function e3(page,dR,name,bM)
local f=aj(page.scroll,UN(1,0,0,dR),nil,14,bM or 0.5)
f.LayoutOrder=page.nextOrder()
local bj=(bM or 0.5)*0.4
f.MouseEnter:Connect(function() tw(f,0.15,{BT=math.max(bj-0.1,0)}) end)
f.MouseLeave:Connect(function() tw(f,0.25,{BT=bj}) end)
table.insert(page.rows,{frame=f,name=(name or ""):lower()})
return f
end
local function eh(r,key)
local h=r.Size.Y.Offset
local y=h>=70 and 4 or math.floor((h-30)/2)
local eJ=z("Frame",{
Size=UO(30,30),Po=UO(10,y),BC=j.Accent,
BT=0.7,Parent=r,
})
C(eJ,9)
local eJs=stroke(eJ,j.Accent,0.62,1)
local g=bC(eJ,key,17,j.Accent)
J(function(c) eJ.BackgroundColor3=c eJs.Color=c g.SetColor(c) end)
return 50
end
local function bx(page,h,text,aS,cS,aH)
local r=e3(page,h,text.." "..(aS or ""))
aH=aH or autoIcon(text)
local x=aH and eh(r,aH) or 14
local b6=P(r,text,15,j.Text,N)
b6.Position=UO(x,aS and 8 or 0)
b6.Size=UN(cS or 0.6,-x,0,aS and 20 or h)
if aS then
local d=P(r,aS,13,j.Sub,bN)
d.Position=UO(x,28)
d.Size=UN(cS or 0.6,-x,0,16)
end
return r
end
local function H(page,cZ)
local f=z("Frame",{Size=UN(1,0,0,24),BT=1,LO=page.nextOrder(),Parent=page.scroll})
local bar=z("Frame",{Size=UO(3,12),Po=UN(0,4,0.5,0),AP=V2(0,0.5),Parent=f})
C(bar,2)
J(function(c) bar.BackgroundColor3=c end)
local l=P(f,cZ:upper(),13,j.Text,N)
l.Position=UO(14,0)
l.Size=UN(1,-14,1,0)
table.insert(page.rows,{frame=f,name="",header=true})
end
local function cO(page,fr)
local r=aj(page.scroll,UN(1,0,0,0),nil,14,0.55)
r.AutomaticSize=AS_.Y
r.LayoutOrder=page.nextOrder()
z("UIPadding",{PaddingTop=UD(0,12),PaddingBottom=UD(0,12),PaddingLeft=UD(0,14),PaddingRight=UD(0,14),Parent=r})
z("TextLabel",{
BT=1,Size=UN(1,0,0,0),AS=AS_.Y,Text=fr,TS=14,
TC=j.Sub,Font=bN,TW=true,RT=true,TX=TXA_.Left,
TY=Enum.TextYAlignment.Top,Parent=r,
})
table.insert(page.rows,{frame=r,name=fr:lower()})
end
local function V(page,c6,dR)
local bA={}
for _,d in c6 do table.insert(bA,d.Text) end
local r=e3(page,dR or 62,table.concat(bA," "))
local cd=z("Frame",{Name="Buttons",Size=US(1,1),BT=1,Parent=r})
z("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UD(0,10),HorizontalAlignment=Enum.HorizontalAlignment.Center,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=SO_.LayoutOrder,Parent=cd})
z("UIPadding",{PaddingLeft=UD(0,10),PaddingRight=UD(0,10),Parent=cd})
local n,out=#c6,{}
for i,d in c6 do
d.Size=UN(1/n,-(10*(n-1))/n,0,46)
d.LayoutOrder=i
out[i]=Button3D(cd,d)
end
return out
end
local function a1(page,text,fR,L,aH)
local r=bx(page,46,text,nil,0.5,aH)
local cB=P(r,fR or "—",14,j.Text,et,TXA_.Right)
cB.AnchorPoint=V2(1,0.5)
cB.Position=UN(1,-38,0.5,0)
cB.Size=UN(0.5,0,1,0)
local cc=z("Frame",{Size=UO(20,20),Po=UN(1,-14,0.5,0),AP=V2(1,0.5),BT=0.8,Parent=r})
C(cc,10)
local gA=z("Frame",{Size=UO(10,10),Po=US(0.5,0.5),AP=V2(0.5,0.5),Parent=cc})
C(gA,5)
local function dH(c) gA.BackgroundColor3=c cc.BackgroundColor3=c end
dH(L or j.Sub)
return {Set=function(t,c) cB.Text=t dH(c or j.Sub) end}
end
local function Toggle(page,text,aa,S,aS,bE)
local r=bx(page,aS and 58 or 52,text,aS,0.68,bE and bE.icon)
local TW,TH,KS=58,32,26
local b1=z("Frame",{
Size=UO(TW+4,TH+4),AP=V2(1,0.5),Po=UN(1,-12,0.5,0),
BC=j.White,Parent=r,
})
C(b1,(TH+4)//2)
z("UIGradient",{Color=CSn_(M(10,10,14),M(120,120,136)),Rotation=90,Parent=b1})
local bd=z("Frame",{Size=UO(TW,TH),AP=V2(0.5,0.5),Po=US(0.5,0.5),BC=M(22,22,28),Parent=b1})
C(bd,TH//2)
local bF=z("Frame",{Size=US(1,1),BC=j.Accent,BT=1,Parent=bd})
C(bF,TH//2)
R(bF,M(255,255,255),M(170,170,170),90)
local bP=z("Frame",{Size=UO(KS,KS),Po=UO(3,3),BT=1,Parent=bd})
local fN=z("Frame",{Size=US(1,1),Po=UO(0,4),BC=j.Black,BT=0.55,Parent=bP})
C(fN,KS//2)
local b0=z("Frame",{Size=US(1,1),BC=j.White,Parent=bP})
C(b0,KS//2)
R(b0,j.White,M(205,205,216),90)
local fj=stroke(b0,j.Accent,1,2)
local aY=aa and true or false
local function ge(s) return s and (TW-KS-3) or 3 end
local function a7()
tw(bF,0.25,{BT=aY and 0 or 1})
tw(bP,0.3,{Po=UO(ge(aY),3)},ES_.Back)
end
J(function(c) bF.BackgroundColor3=c fj.Color=c end)
bF.BackgroundTransparency=aY and 0 or 1
bP.Position=UO(ge(aY),3)
local a9=z("TextButton",{Size=US(1,1),BT=1,Text="",ZIndex=4,Parent=r})
a9.Activated:Connect(function()
aY=not aY
a7()
aB(S,aY)
end)
local cR={}
function cR.Set(v,dG)
aY=v and true or false
a7()
if not dG then aB(S,aY) end
end
function cR.Get() return aY end
return cR
end
local function ah(page,text,min,max,aa,S,bE)
bE=bE or {}
aa=math.clamp(aa,min,max)
local step,dec=bE.step or 1,bE.decimals or 0
local cT=page.realScroll or page.scroll
local r=e3(page,74,text)
local ik=bE.icon or autoIcon(text)
local lx=ik and eh(r,ik) or 14
local b6=P(r,text,15,j.Text,N)
b6.Position=UO(lx,8)
b6.Size=UN(0.6,-lx,0,20)
local bm=P(r,"",15,j.Accent,N,TXA_.Right)
bm.AnchorPoint=V2(1,0)
bm.Position=UN(1,-14,0,8)
bm.Size=UN(0.4,0,0,20)
J(function(c) bm.TextColor3=c end)
local b1=z("Frame",{Size=UN(1,-40,0,14),Po=UN(0,20,0,47),BC=j.White,Parent=r})
C(b1,7)
z("UIGradient",{Color=CSn_(M(10,10,14),M(120,120,136)),Rotation=90,Parent=b1})
local bd=z("Frame",{Size=UN(1,-4,1,-4),Po=UO(2,2),BC=M(22,22,28),Parent=b1})
C(bd,5)
local bF=z("Frame",{Size=US(0,1),BC=j.Accent,Parent=bd})
C(bF,5)
R(bF,j.White,M(165,165,165),90)
local KS=26
local bP=z("Frame",{Size=UO(KS,KS),AP=V2(0.5,0.5),Po=US(0,0.5),BT=1,ZIndex=3,Parent=bd})
local b0=z("Frame",{Size=US(1,1),BC=j.White,Parent=bP})
C(b0,KS//2)
R(b0,j.White,M(205,205,216),90)
local fj=stroke(b0,j.Accent,1,2)
J(function(c) bF.BackgroundColor3=c fj.Color=c end)
local function gg(v)
local s=dec>0 and string.format("%."..dec.."f",v) or tostring(math.floor(v+0.5))
return s..(bE.suffix or "")
end
local fE=aa
local function a7(v)
local a=(v-min)/(max-min)
bF.Size=US(a,1)
bP.Position=US(a,0.5)
bm.Text=gg(v)
end
local function dr(v,gP)
v=math.clamp(math.floor(v/step+0.5)*step,min,max)
fE=v
a7(v)
if gP then aB(S,v) end
end
a7(aa)
local a9=z("Frame",{Po=UN(0,6,0,32),Size=UN(1,-12,0,42),BT=1,Active=true,Parent=r})
local at,dragInput=false,nil
local function fu(x)
local a=math.clamp((x-bd.AbsolutePosition.X)/math.max(bd.AbsoluteSize.X,1),0,1)
dr(min+(max-min)*a,true)
end
a9.InputBegan:Connect(function(input)
if input.UserInputType==UT_.MouseButton1 or input.UserInputType==UT_.Touch then
at,dragInput=true,input
cT.ScrollingEnabled=false
fu(input.Position.X)
end
end)
Q(UIS_.InputChanged:Connect(function(input)
if at and (input.UserInputType==UT_.MouseMovement or (input.UserInputType==UT_.Touch and input==dragInput)) then
fu(input.Position.X)
end
end))
Q(UIS_.InputEnded:Connect(function(input)
if at and (input.UserInputType==UT_.MouseButton1 or (input.UserInputType==UT_.Touch and input==dragInput)) then
at,dragInput=false,nil
cT.ScrollingEnabled=true
end
end))
local cR={}
function cR.Set(v,dG) dr(v,not dG) end
function cR.Get() return fE end
return cR
end
local function dE(page,text,aV,aa,S)
local n=#aV
local r=e3(page,46,text)
r.ClipsDescendants=true
local ik=autoIcon(text)
local lx=ik and eh(r,ik) or 14
local b6=P(r,text,15,j.Text,N)
b6.Position=UO(lx,0)
b6.Size=UN(0.5,-lx,0,46)
local cB=P(r,aa,14,j.Accent,N,TXA_.Right)
cB.AnchorPoint=V2(1,0)
cB.Position=UN(1,-40,0,0)
cB.Size=UN(0.5,0,0,46)
J(function(c) cB.TextColor3=c end)
local gG=fQ(r,UN(1,-22,0,23),j.Sub)
local gK=z("TextButton",{Size=UN(1,0,0,46),BT=1,Text="",ZIndex=4,Parent=r})
local bJ,selected,isOpen={},aa,false
local function style()
for i,b in bJ do b.TextColor3=(aV[i]==selected) and j.Accent or j.Text end
end
local function aT(v)
isOpen=v
tw(r,0.3,{Size=UN(1,0,0,v and (46+n*42+8) or 46)})
tw(gG.Root,0.3,{Rotation=v and 180 or 0})
end
for i,dv in aV do
local b=z("TextButton",{
Po=UN(0,8,0,50+(i-1)*42),Size=UN(1,-16,0,38),BC=j.Face,
BT=0.6,Text=dv,TS=14,Font=N,TC=j.Text,
ABC=false,Parent=r,
})
C(b,10)
b.Activated:Connect(function()
selected=dv cB.Text=dv style() aT(false)
aB(S,dv)
end)
bJ[i]=b
end
style()
gK.Activated:Connect(function() aT(not isOpen) end)
end
local function U(page,text,aV,aa,S)
local n=#aV
local r=e3(page,78,text)
local ik=autoIcon(text)
local lx=ik and eh(r,ik) or 14
local b6=P(r,text,15,j.Text,N)
b6.Position=UO(lx,8)
b6.Size=UN(1,-lx-14,0,20)
local ez=z("Frame",{Po=UN(0,12,0,38),Size=UN(1,-24,0,32),BC=j.Base,BT=0.35,Parent=r})
C(ez,10)
stroke(ez,j.White,0.9,1)
local bV=z("Frame",{Size=UN(1/n,-4,1,-4),Po=UN(0,2,0,2),BC=j.Accent,Parent=ez})
C(bV,8)
R(bV,j.White,M(196,196,206),90)
J(function(c) bV.BackgroundColor3=c end)
local gj=table.find(aV,aa) or 1
local bJ={}
local function a7()
tw(bV,0.28,{Po=UN((gj-1)/n,2,0,2)},ES_.Back)
for i,b in bJ do b.TextColor3=(i==gj) and j.Dark or j.Sub end
end
for i,dv in aV do
local b=z("TextButton",{
Po=UN((i-1)/n,0,0,0),Size=UN(1/n,0,1,0),BT=1,Text=dv,
TS=13,Font=N,TC=j.Sub,ZIndex=2,Parent=ez,
})
b.Activated:Connect(function() gj=i a7() aB(S,dv) end)
bJ[i]=b
end
a7()
end
local function dg(page,text,d4,aa,S,aS,aH)
local r=bx(page,aS and 58 or 54,text,aS,0.45,aH)
local box=z("TextBox",{
AP=V2(1,0.5),Po=UN(1,-12,0.5,0),Size=UO(150,36),
BC=j.Base,BT=0.3,Text=aa or "",PlaceholderText=d4,
PlaceholderColor3=j.Sub,TC=j.Text,Font=et,TS=14,ClearTextOnFocus=false,Parent=r,
})
C(box,10)
local st=stroke(box,j.White,0.88,1)
box.Focused:Connect(function() tw(st,0.15,{Color=j.Accent,Transparency=0.2}) end)
box.FocusLost:Connect(function(eC)
tw(st,0.15,{Color=j.White,Transparency=0.88})
aB(S,box.Text,eC,box)
end)
return box
end
local header=z("Frame",{Name="Header",Size=UN(1,0,0,56),BT=1,Active=true,Parent=bG})
z("Frame",{Size=UN(1,-24,0,1),Po=UN(0,12,1,-1),BC=j.White,BT=0.9,Parent=header})
local eE=z("Frame",{Size=UO(44,44),Po=UO(14,6),BC=j.White,Parent=header})
C(eE,11)
local fp=R(eE,j.Accent,j.Accent,45)
J(function(c) fp.Color=CSn_(c:Lerp(j.White,0.3),c:Lerp(j.Black,0.35)) end)
eE.BackgroundTransparency=1
dc(eE,12,16)
local bU=P(header,dZ,19,j.Text,N)
bU.Position=UO(70,9)
bU.Size=UO(120,20)
local bT=P(header,"v"..cq,13,j.Sub,bN)
bT.Position=UO(70,29)
bT.Size=UO(190,16)
local function dI(key,eu,gQ,S)
local b=z("TextButton",{
Size=UO(34,34),AP=V2(1,0.5),Po=UN(1,-eu,0.5,-1),
BC=j.Face,BT=0.45,Text="",ABC=false,Parent=header,
})
C(b,17)
stroke(b,j.White,0.85,1)
local g=bC(b,key,16,gQ or j.Sub)
b.MouseEnter:Connect(function() tw(b,0.12,{BT=0.1}) tw(g.Scale,0.15,{Scale=1.15},ES_.Back) end)
b.MouseLeave:Connect(function() tw(b,0.15,{BT=0.45}) tw(g.Scale,0.15,{Scale=1}) end)
b.MouseButton1Down:Connect(function() tw(g.Scale,0.06,{Scale=0.8}) end)
b.MouseButton1Up:Connect(function() tw(g.Scale,0.25,{Scale=1},ES_.Back) end)
b.Activated:Connect(function() aB(S) end)
return b
end
local bV=aj(header,UO(130,36),UN(1,-138,0,10),18,0.5)
bV.AnchorPoint=V2(1,0)
local d2=z("ImageLabel",{Size=UO(28,28),Po=UO(4,4),BC=j.Face,Parent=bV})
C(d2,14)
task.spawn(function()
local ok,img=pcall(function()
return Players:GetUserThumbnailAsync(player.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100)
end)
if ok and d2.Parent then d2.Image=img end
end)
local b7=P(bV,player.DisplayName,12,j.Text,N)
b7.Position=UO(38,0)
b7.Size=UN(1,-44,1,0)
do
local at,c2,startPos
header.InputBegan:Connect(function(input)
if input.UserInputType==UT_.MouseButton1 or input.UserInputType==UT_.Touch then
at,c2,startPos=true,input.Position,am.Position
input.Changed:Connect(function()
if input.UserInputState==Enum.UserInputState.End then at=false end
end)
end
end)
Q(UIS_.InputChanged:Connect(function(input)
if at and (input.UserInputType==UT_.MouseMovement or input.UserInputType==UT_.Touch) then
local d=input.Position-c2
local vp=ck().ViewportSize
local ox=math.clamp(startPos.X.Offset+d.X,-vp.X/2+80,vp.X/2-80)
local oy=math.clamp(startPos.Y.Offset+d.Y,-vp.Y/2+60,vp.Y/2-48)
D.dragged=true
am.Position=UN(startPos.X.Scale,ox,startPos.Y.Scale,oy)
end
end))
end
local main=z("Frame",{Name="Main",Po=UO(0,56),Size=UN(1,0,1,-56),BT=1,Parent=bG})
local ee=aj(main,UN(0,138,1,-18),UO(10,8),16,0.55)
local dk=z("ScrollingFrame",{
Po=UO(4,4),Size=UN(1,-8,1,-8),BT=1,
ScrollBarThickness=2,CanvasSize=UO(0,7*46),ScrollingDirection=Enum.ScrollingDirection.Y,Parent=ee,
})
local aK=z("Frame",{Po=UO(156,8),Size=UN(1,-166,1,-18),BT=1,Parent=main})
local cb=aj(aK,UN(1,0,0,38),nil,12,0.5)
local eA=z("Frame",{Size=UO(34,38),BT=1,Parent=cb})
bC(eA,"search",16,j.Sub)
local a5=z("TextBox",{
Po=UO(34,0),Size=UN(1,-70,1,0),BT=1,Text="",
PlaceholderText="Search this page…",PlaceholderColor3=j.Sub,TC=j.Text,Font=et,TS=14,
TX=TXA_.Left,ClearTextOnFocus=false,Parent=cb,
})
local cJ=z("TextButton",{AP=V2(1,0.5),Po=UN(1,-6,0.5,0),Size=UO(28,28),BT=1,Text="",ABC=false,Visible=false,Parent=cb})
bC(cJ,"close",14,j.Sub)
cJ.Activated:Connect(function() a5.Text="" end)
local d6=z("Frame",{Po=UO(0,46),Size=UN(1,0,1,-46),BT=1,CD=true,Parent=aK})
local aO={}
local function d8(page,q)
q=q:lower()
for _,e in page.rows do
if e.header then e.frame.Visible=(q=="")
else e.frame.Visible=(q=="" or e.name:find(q,1,true)~=nil) end
end
end
a5:GetPropertyChangedSignal("Text"):Connect(function()
cJ.Visible=#a5.Text>0
local p=aO[D.currentTab]
if p then d8(p,a5.Text) end
end)
local bH=z("Frame",{
Name="Notifications",AP=V2(1,0),Po=UN(1,-16,0,bl()+6),
Size=UO(270,400),BT=1,Parent=ek,
})
z("UIListLayout",{Padding=UD(0,8),SortOrder=SO_.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Right,Parent=bH})
bS=z("UIScale",{Parent=bH})
local cg,toastOrder={},0
F=function(cZ,gT,ex,gw)
if not D.notifications and not gw then return end
ex=ex or "info"
local gh=({info=j.Accent,success=j.Good,warn=j.Warn,error=j.Bad})[ex] or j.Accent
local aH=({info="info",success="success",warn="warning",error="error"})[ex] or "info"
toastOrder-= 1
local dQ=z("Frame",{Size=UO(270,62),BT=1,LO=toastOrder,Parent=bH})
local as=z("CanvasGroup",{
Size=US(1,1),Po=UO(300,0),BT=1,
GT=1,Parent=dQ,
})
C(as,16)
stroke(as,j.White,0.86,1)
local gU=z("Frame",{Size=US(1,1),BC=M(30,30,38),BT=0.05,Parent=as})
R(gU,M(255,255,255),M(190,190,200),90)
local ic=z("Frame",{Size=UO(34,34),Po=UO(12,14),BC=gh,BT=0.8,Parent=as})
C(ic,17)
bC(ic,aH,18,gh)
local t1=P(as,cZ,15,j.Text,N)
t1.Position=UO(56,9)
t1.Size=UN(1,-66,0,20)
local t2=P(as,gT,13,j.Sub,bN)
t2.Position=UO(56,30)
t2.Size=UN(1,-66,0,18)
local bar=z("Frame",{AP=V2(0,1),Po=US(0,1),Size=UN(1,0,0,3),BC=gh,Parent=as})
local click=z("TextButton",{Size=US(1,1),BT=1,Text="",ZIndex=5,Parent=as})
table.insert(cg,dQ)
if #cg>4 then
local eV=table.remove(cg,1)
if eV then eV:Destroy() end
end
tw(as,0.4,{Po=UO(0,0),GT=0},ES_.Back)
TwS_:Create(bar,TIn_(D.notifDuration,ES_.Linear),{Size=UN(0,0,0,3)}):Play()
local dead=false
local function em()
if dead then return end
dead=true
local i=table.find(cg,dQ)
if i then table.remove(cg,i) end
local t=tw(as,0.3,{Po=UO(300,0),GT=1},ES_.Quint,ED_.In)
t.Completed:Once(function() dQ:Destroy() end)
end
click.Activated:Connect(em)
task.delay(D.notifDuration,function() if dQ.Parent then em() end end)
end
Confirm=function(cZ,fS,d7,eZ,danger)
local bZ=z("Frame",{Name="Overlay",Size=US(1,1),BC=j.Black,BT=1,Active=true,ZIndex=50,Parent=bG})
local as=aj(bZ,UO(310,164),US(0.5,0.5),18,0.1)
as.AnchorPoint=V2(0.5,0.5)
local sc=z("UIScale",{Scale=0.88,Parent=as})
local t1=P(as,cZ,16,j.Text,N)
t1.Position=UO(18,14)
t1.Size=UN(1,-36,0,22)
local t2=P(as,fS,13,j.Sub,bN)
t2.TextWrapped=true
t2.TextYAlignment=Enum.TextYAlignment.Top
t2.Position=UO(18,42)
t2.Size=UN(1,-36,0,54)
local function close()
tw(bZ,0.2,{BT=1})
tw(sc,0.2,{Scale=0.9})
task.delay(0.22,function() bZ:Destroy() end)
end
Button3D(as,{Text="Cancel",Position=UO(14,104),Size=UN(0.5,-20,0,46),Callback=close})
Button3D(as,{
Text=d7 or "Confirm",Variant=danger and "danger" or "primary",
Position=UN(0.5,6,0,104),Size=UN(0.5,-20,0,46),
Callback=function() close() aB(eZ) end,
})
tw(bZ,0.25,{BT=0.45})
tw(sc,0.35,{Scale=1},ES_.Back)
end
local fv={infJump=false}
local bi={WalkSpeed=nil,JumpPower=nil}
local al={
FOV=(ck() and ck().FieldOfView) or 70,Gravity=Workspace.Gravity,
}
do
local h=ag()
al.Walk=h and h.WalkSpeed or 16
al.Jump=h and h.JumpPower or 50
end
local function aq()
local hum=ag()
if not hum then return end
if bi.WalkSpeed then hum.WalkSpeed=bi.WalkSpeed end
if bi.JumpPower then hum.UseJumpPower=true hum.JumpPower=bi.JumpPower end
end
local Fly={enabled=false,speed=60,up=false,down=false}
local function cz()
Fly.enabled=false
if Fly.conn then Fly.conn:Disconnect() Fly.conn=nil end
if Fly.lv then Fly.lv:Destroy() Fly.lv=nil end
if Fly.ao then Fly.ao:Destroy() Fly.ao=nil end
if Fly.att then Fly.att:Destroy() Fly.att=nil end
end
local function fa()
local root,hum=aJ(),ag()
if not (root and hum) then return false end
cz()
Fly.enabled=true
Fly.att=z("Attachment",{Name="RSBFlyAtt",Parent=root})
Fly.lv=z("LinearVelocity",{
Attachment0=Fly.att,MaxForce=math.huge,RelativeTo=Enum.ActuatorRelativeTo.World,
VelocityConstraintMode=Enum.VelocityConstraintMode.Vector,VectorVelocity=Vector3.zero,Parent=root,
})
Fly.ao=z("AlignOrientation",{
Mode=Enum.OrientationAlignmentMode.OneAttachment,Attachment0=Fly.att,MaxTorque=math.huge,
Responsiveness=40,Parent=root,
})
Fly.conn=RS_.RenderStepped:Connect(function()
if not (Fly.lv and Fly.ao) then return end
local gF=(Fly.up and 1 or 0)-(Fly.down and 1 or 0)
local dl=hum.MoveDirection+Vector3.new(0,gF,0)
if dl.Magnitude>1 then dl=dl.Unit end
Fly.lv.VectorVelocity=dl*Fly.speed
local dN=ck().CFrame.LookVector
local dJ=Vector3.new(dN.X,0,dN.Z)
if dJ.Magnitude>0.01 then Fly.ao.CFrame=CFrame.lookAt(Vector3.zero,dJ) end
end)
return true
end
Q(UIS_.JumpRequest:Connect(function()
if fv.infJump then
local hum=ag()
if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
end
end))
local function cE(en)
local hum=en:WaitForChild("Humanoid",10)
if not hum then return end
task.wait(0.15)
aq()
cz()
if UI.fly then UI.fly.Set(false,true) end
end
if player.Character then task.spawn(cE,player.Character) end
Q(player.CharacterAdded:Connect(cE))
local B,A,ct,bb,av,ac,aA,an,bn,bt,ay,aC,RENDER_NAME=(function()
local B,A,ct,bb,av,ac,aA,an,bn,bt,ay,aC,RENDER_NAME
local Camera=Workspace.CurrentCamera
Q(Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() Camera=Workspace.CurrentCamera end))
local e4=UIS_.TouchEnabled and not UIS_.MouseEnabled
RENDER_NAME="RSB_Aim_Step"
pcall(function() RS_:UnbindFromRenderStep(RENDER_NAME) end)
B={
Enabled=true,
Mode=e4 and "Toggle" or "Hold",
StartOn=true,
FOV=160,MaxDistance=300,AimPart="Smart",Priority="Smart",
TeamCheck=true,WallCheck=true,IgnoreForceField=true,
IncludeNPCs=true,AllHumanoids=true,TargetTag="AimAssistTarget",
Sticky=true,StickyFOVMultiplier=1.35,SwitchMargin=0.7,
Strength=0.6,Magnetism=0.6,Smoothing=12,MaxTurnRate=300,Deadzone=0.75,EngageTime=0.1,
Prediction=false,ProjectileSpeed=450,PredictionScale=1,
ShowFOV=true,ShowMarker=true,ShowInfo=true,Debug=false,
ShowButton=true,ButtonScale=1,AutoFade=true,
ESP=false,ESPHighlight=true,ESPNames=true,ESPHealth=true,ESPDistance=true,
ESPTeamColors=true,ESPShowTeammates=true,ESPMaxDistance=1000,ESPNPCs=true,ESPSelf=false,
ESPBoxes=true,ESPTracers=false,ESPVisible=true,ESPTracerFrom="Bottom",
}
if type(O.aim)=="table" then
for k,v in O.aim do
if B[k]~=nil and type(B[k])==type(v) then B[k]=v end
end
end
function ac()
if not writefile then return end
O.aim=table.clone(B)
W()
end
local eB=UT_.MouseButton2
local e6=KC_.ButtonL2
local ey=KC_.F6
local dm=0.1
ct={
SOFT={Strength=0.35,Magnetism=0.3,Smoothing=8,MaxTurnRate=160,FOV=130,Deadzone=1.5},
BALANCED={Strength=0.6,Magnetism=0.6,Smoothing=12,MaxTurnRate=300,FOV=160,Deadzone=0.75},
STRONG={Strength=0.85,Magnetism=0.9,Smoothing=18,MaxTurnRate=560,FOV=220,Deadzone=0.4},
ULTRA={Strength=1,Magnetism=1.2,Smoothing=30,MaxTurnRate=1100,FOV=280,Deadzone=0.15},
}
bb={
Toggle="Tap the AIM button to turn assist on / off.",
Hold="Assist works while you hold AIM (RMB / L2).",
Always="Always on. Tap AIM to disable.",
OnTouch="Assist works while a finger is on the screen.",
}
A={
holding=false,toggled=(B.Mode=="Toggle" and B.StartOn),
target=nil,lockedAt=0,lastScan=0,
}
local ar,worldTouchCount={},0
function bn()
if not B.Enabled then return false end
local b9=B.Mode
if b9=="Always" then return true
elseif b9=="Toggle" then return A.toggled
elseif b9=="OnTouch" then return worldTouchCount>0 end
return A.holding
end
function av(key)
if Bound[key] then Bound[key].Set(B[key],true) end
end
ay=z("ScreenGui",{
Name="RSB_Overlay",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=98,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling,Parent=bz,
})
co(ay)
local br=z("Frame",{
Name="FOV",AP=V2(0.5,0.5),BT=1,
Size=UO(B.FOV*2,B.FOV*2),Visible=false,Parent=ay,
})
z("UICorner",{CR=UD(1,0),Parent=br})
local a2=stroke(br,j.Sub,0.5,1.5)
local marker=z("Frame",{
Name="Marker",AP=V2(0.5,0.5),BT=1,
Size=UO(34,34),Visible=false,ZIndex=5,Parent=ay,
})
z("UICorner",{CR=UD(1,0),Parent=marker})
stroke(marker,j.Bad,0.05,2)
local e2=z("Frame",{
AP=V2(0.5,0.5),Po=US(0.5,0.5),Size=UO(4,4),
BC=j.Bad,ZIndex=6,Parent=marker,
})
z("UICorner",{CR=UD(1,0),Parent=e2})
for i=0,3 do
local a=math.rad(i*90)
local t=z("Frame",{
AP=V2(0.5,0.5),Po=UN(0.5,math.sin(a)*25,0.5,-math.cos(a)*25),
Size=(i%2==0) and UO(2,8) or UO(8,2),
BC=j.Bad,ZIndex=6,Parent=marker,
})
C(t,1)
end
local dK=z("Frame",{
Name="Chip",AP=V2(0.5,0),Po=UN(0.5,0,1,8),Size=UO(140,34),
BC=j.Dark,BT=0.2,ZIndex=6,Parent=marker,
})
C(dK,8)
stroke(dK,j.Bad,0.55,1)
local fl=z("TextLabel",{
BT=1,Po=UO(8,3),Size=UN(1,-16,0,16),Text="",
TC=j.Text,Font=FONT_M,TS=11,TTR=Enum.TextTruncate.AtEnd,
TX=TXA_.Left,ZIndex=7,Parent=dK,
})
local d9=z("Frame",{Po=UN(0,8,1,-10),Size=UN(1,-16,0,4),BC=j.Track,ZIndex=7,Parent=dK})
C(d9,2)
local hpFill=z("Frame",{Size=US(1,1),BC=j.Good,ZIndex=8,Parent=d9})
C(hpFill,2)
local cM=z("TextLabel",{
AP=V2(0,1),Po=UN(0,12,1,-12),Size=UO(420,34),
BC=j.Dark,BT=0.3,Text="",TC=j.Accent,Font=FONT_M,
TS=11,TW=true,Visible=false,ZIndex=30,Parent=ay,
})
C(cM,8)
local db={
Head={"Head"},
Torso={"UpperTorso","Torso","HumanoidRootPart"},
Closest={"Head","UpperTorso","Torso","LowerTorso","HumanoidRootPart"},
Smart={"Head","UpperTorso","Torso","LowerTorso","HumanoidRootPart"},
}
local a6=RaycastParams.new()
a6.FilterType=Enum.RaycastFilterType.Exclude
a6.IgnoreWater=true
a6.RespectCanCollide=true
local function bv(origin,target,aD)
local dl=target-origin
for _=1,3 do
a6.FilterDescendantsInstances=aD
local a9=Workspace:Raycast(origin,dl,a6)
if not a9 then return true end
local aU=a9.Instance
if aU.Transparency>=0.9 then
aD[#aD+1]=aU
else
return false
end
end
return false
end
local du,VIS_GRACE=0.07,0.14
local dX=setmetatable({},{__mode="k"})
local function cj(origin,part,model)
local bw=os.clock()
local c=dX[model]
if c and c.part==part and bw-c.t<du then return c.vis end
local aD={model}
local en=player.Character
if en then aD[2]=en end
local aQ=part.Position
local vis=bv(origin,aQ,aD)
if not vis then
local cf,sz=part.CFrame,part.Size
local r,u=cf.RightVector*sz.X*0.42,cf.UpVector*sz.Y*0.42
vis=bv(origin,aQ+u,aD) or bv(origin,aQ+r,aD)
or bv(origin,aQ-r,aD) or bv(origin,aQ-u,aD)
end
if not c then c={} dX[model]=c end
c.t,c.part=bw,part
if vis then c.seen=bw end
c.vis=vis or (c.seen~=nil and bw-c.seen<VIS_GRACE)
return c.vis
end
local function dC(p)
local e5=player.Team
return e5~=nil and p.Team==e5
end
local aZ={seen=0,dead=0,ff=0,off=0,fov=0,dist=0,wall=0}
local function dS(model,a3,origin,fov,ae,gf)
if not model or not model.Parent then return nil end
aZ.seen+=1
local hum=model:FindFirstChildOfClass("Humanoid")
if not hum or hum.Health<=0 then aZ.dead+=1 return nil end
if B.IgnoreForceField and model:FindFirstChildOfClass("ForceField") then aZ.ff+=1 return nil end
local root=model.PrimaryPart or model:FindFirstChild("HumanoidRootPart")
if root and (root.Position-origin).Magnitude>B.MaxDistance+8 then aZ.dist+=1 return nil end
local cp=B.AimPart
local bA=db[cp] or db.Smart
local gt=cp=="Closest" or cp=="Smart"
local gv=cp=="Smart"
local aw,bestPx,bestScore=nil,math.huge,math.huge
local cL,preferScore=nil,nil
for _,name in ipairs(bA) do
local part=model:FindFirstChild(name)
if part and part:IsA("BasePart") then
local vp,onScreen=Camera:WorldToViewportPoint(part.Position)
if onScreen then
local px=(V2(vp.X,vp.Y)-a3).Magnitude
local sc=px
if gv and name=="Head" then
sc+=((part.Position-origin).Magnitude<120) and-14 or 20
end
if sc<bestScore then aw,bestPx,bestScore=part,px,sc end
if part==ae then cL,preferScore=px,sc end
end
if not gt then break end
end
end
if aw and cL and ae~=aw and preferScore<=bestScore+22 then
aw,bestPx=ae,cL
end
if not aw then aZ.off+=1 return nil end
if bestPx>fov then aZ.fov+=1 return nil end
local dist=(aw.Position-origin).Magnitude
if dist>B.MaxDistance then aZ.dist+=1 return nil end
if not gf and B.WallCheck and not cj(origin,aw,model) then aZ.wall+=1 return nil end
local score
local pr=B.Priority
if pr=="Distance" then score=dist
elseif pr=="Health" then score=hum.Health
elseif pr=="Crosshair" then score=bestPx
else
local hp=hum.MaxHealth>0 and math.clamp(hum.Health/hum.MaxHealth,0,1) or 1
score=bestPx+dist*0.1+hp*12
end
return {model=model,player=nil,hum=hum,part=aw,px=bestPx,dist=dist,score=score,vel=nil}
end
local b8,cy,humDirty={},{},true
local function b4(d)
if d:IsA("Humanoid") then
local m=d.Parent
if m and m:IsA("Model") then b8[m]=d humDirty=true end
end
end
for _,d in ipairs(Workspace:GetDescendants()) do b4(d) end
Q(Workspace.DescendantAdded:Connect(b4))
Q(Workspace.DescendantRemoving:Connect(function(d)
if d:IsA("Humanoid") then
for m,h in pairs(b8) do
if h==d then b8[m]=nil humDirty=true break end
end
end
end))
local function a8()
if humDirty then
humDirty=false
table.clear(cy)
for m in pairs(b8) do
if m.Parent then cy[#cy+1]=m else b8[m]=nil end
end
end
return cy
end
local bq=nil
local function d1(model,plr,a3,origin,fov,ae)
local info=dS(model,a3,origin,fov,ae,true)
if info and (bq==nil or info.score<bq.score) then
if B.WallCheck and not cj(origin,info.part,model) then aZ.wall+=1 return end
info.player=plr
bq=info
end
end
local function d5(a3,origin,fov,ae)
bq=nil
for _,plr in ipairs(Players:GetPlayers()) do
if plr~=player and plr.Character and not (B.TeamCheck and dC(plr)) then
d1(plr.Character,plr,a3,origin,fov,ae)
end
end
if B.IncludeNPCs then
local list=B.AllHumanoids and a8() or CollectionService:GetTagged(B.TargetTag)
for _,aU in ipairs(list) do
if aU:IsA("Model") and aU~=player.Character and not Players:GetPlayerFromCharacter(aU) then
d1(aU,nil,a3,origin,fov,ae)
end
end
end
return bq
end
local function c5(info,origin)
local aQ=info.part.Position
if B.Prediction and B.ProjectileSpeed>0 then
local vel=info.vel
if not vel or vel.Magnitude<0.5 then vel=info.part.AssemblyLinearVelocity end
if vel.Magnitude<0.5 and info.hum then vel=info.hum.MoveDirection*info.hum.WalkSpeed end
local t=info.dist/B.ProjectileSpeed
for _=1,2 do
local p=aQ+vel*t*B.PredictionScale
t=(p-origin).Magnitude/B.ProjectileSpeed
end
aQ+=vel*t*B.PredictionScale
end
return aQ
end
local function cA()
local ga=UIS_:GetLastInputType()
local eI=ga==UT_.Touch or ga.Name:sub(1,7)=="Gamepad"
if not eI and UIS_.MouseEnabled and UIS_.MouseBehavior~=Enum.MouseBehavior.LockCenter then
return UIS_:GetMouseLocation()
end
return Camera.ViewportSize*0.5
end
local function eW(a3,f1,dt,e9,px)
local cf=Camera.CFrame
local origin=cf.Position
local fs=f1-origin
if fs.Magnitude<1e-3 then return false end
local ea=Camera:ViewportPointToRay(a3.X,a3.Y).Direction.Unit
local fC=fs.Unit
local fw=math.acos(math.clamp(ea:Dot(fC),-1,1))
if fw<=math.rad(B.Deadzone) then return true end
local f3=ea:Cross(fC)
if f3.Magnitude<1e-5 then return true end
local gp=1+B.Magnetism*(1-math.clamp(px/math.max(B.FOV,1),0,1))
local fm=math.min(B.Strength*gp,1)
local f4=1-math.exp(-B.Smoothing*dt)
local turn=math.min(fw*f4*fm*e9,math.rad(B.MaxTurnRate)*dt)
if turn<=0 then return true end
local el=CFrame.fromAxisAngle(f3.Unit,turn)*cf.LookVector
if math.abs(el.Unit.Y)>0.999 then return true end
Camera.CFrame=CFrame.lookAt(origin,origin+el)
return true
end
local fb=z("Frame",{Name="ESP",Size=US(1,1),BT=1,Parent=ay})
local au,espAccum={},0
local function df(model)
local it=au[model]
if it then
pcall(function() it.hl:Destroy() end)
pcall(function() it.root:Destroy() end)
au[model]=nil
end
end
function bt()
for model in pairs(au) do df(model) end
end
local function dL(G,size,f7)
return z("TextLabel",{
BT=1,Size=UO(180,16),AP=f7,Text="",TC=j.White,
TST=0.35,TSC=j.Black,Font=N,TS=size,Parent=G,
})
end
local function eO(model)
local hl=z("Highlight",{
Adornee=model,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,
FillTransparency=0.8,OutlineTransparency=0,Parent=model,
})
local root=z("Frame",{Name="T",Size=US(1,1),BT=1,Visible=false,Parent=fb})
local box=z("Frame",{BC=j.White,BT=0.93,Parent=root})
local hpBg=z("Frame",{BC=j.Dark,BT=0.25,Parent=root})
local it={
hl=hl,root=root,box=box,bs=stroke(box,j.White,0,1.5),hpBg=hpBg,frac=1,on=false,
hpFill=z("Frame",{AP=V2(0,1),Po=US(0,1),Size=US(1,1),BC=j.Good,Parent=hpBg}),
nm=dL(root,13,V2(0.5,1)),ds=dL(root,12,V2(0.5,0)),
tr=z("Frame",{AP=V2(0.5,0.5),BC=j.White,Parent=root}),
}
au[model]=it
return it
end
local function bD(model,plr,origin,bX)
if not model.Parent or (model==player.Character and not B.ESPSelf) then return end
local hum=model:FindFirstChildOfClass("Humanoid")
local root=model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
if not hum or not root or hum.Health<=0 then return end
if plr and not B.ESPShowTeammates and dC(plr) then return end
local dist=(root.Position-origin).Magnitude
if dist>B.ESPMaxDistance then return end
bX[model]=true
local it=au[model] or eO(model)
local eL=A.target~=nil and A.target.model==model
local L=j.Bad
if B.ESPTeamColors and plr and plr.Team then L=plr.TeamColor.Color end
if B.ESPVisible then
L=cj(origin,model:FindFirstChild("Head") or root,model) and j.Good or j.Bad
end
if eL then L=j.Accent end
it.rp,it.on=root,true
it.frac=hum.MaxHealth>0 and math.clamp(hum.Health/hum.MaxHealth,0,1) or 1
it.hl.Enabled=B.ESPHighlight
it.hl.FillColor,it.hl.OutlineColor=L,L
it.bs.Color,it.bs.Thickness=L,eL and 2.5 or 1.5
it.box.BackgroundColor3,it.tr.BackgroundColor3,it.nm.TextColor3=L,L,L
it.nm.Text=plr and plr.DisplayName or model.Name
it.ds.Text=string.format("%d st",math.floor(dist+0.5))
it.hpFill.BackgroundColor3=j.Bad:Lerp(j.Good,it.frac)
end
local fK,ESP_BOT=Vector3.new(0,2.8,0),Vector3.new(0,3.1,0)
local function fk()
local vs=Camera.ViewportSize
local dV=B.ESPTracerFrom
local ox,oy=vs.X/2,dV=="Top" and 0 or (dV=="Center" and vs.Y/2 or vs.Y)
for _,it in pairs(au) do
local gn=false
local r=it.rp
if it.on and r and r.Parent then
local aQ=r.Position
local ej=Camera:WorldToViewportPoint(aQ+fK)
local eb=Camera:WorldToViewportPoint(aQ-ESP_BOT)
if ej.Z>0 and eb.Z>0 then
gn=true
local h=math.max(eb.Y-ej.Y,6)
local w=h*0.55
local cx=(ej.X+eb.X)*0.5
it.box.Visible=B.ESPBoxes
it.box.Position=UO(cx-w*0.5,ej.Y)
it.box.Size=UO(w,h)
it.hpBg.Visible=B.ESPHealth
it.hpBg.Position=UO(cx-w*0.5-7,ej.Y)
it.hpBg.Size=UO(3,h)
it.hpFill.Size=US(1,it.frac)
it.nm.Visible=B.ESPNames
it.nm.Position=UO(cx,ej.Y-3)
it.ds.Visible=B.ESPDistance
it.ds.Position=UO(cx,eb.Y+3)
it.tr.Visible=B.ESPTracers
if B.ESPTracers then
local dx,dy=cx-ox,eb.Y-oy
it.tr.Size=UO(math.sqrt(dx*dx+dy*dy),1.5)
it.tr.Position=UO((cx+ox)*0.5,(eb.Y+oy)*0.5)
it.tr.Rotation=math.deg(math.atan2(dy,dx))
end
end
end
it.root.Visible=gn
end
end
local function eT(dt)
if not B.ESP or not Camera then
if next(au) then bt() end
return
end
espAccum+=dt
if espAccum>=0.1 then
espAccum=0
local origin=Camera.CFrame.Position
local bX={}
for _,plr in ipairs(Players:GetPlayers()) do
if plr~=player and plr.Character then bD(plr.Character,plr,origin,bX) end
end
if player.Character and B.ESPSelf then bD(player.Character,player,origin,bX) end
if B.ESPNPCs then
for _,m in ipairs(a8()) do
if not bX[m] and not Players:GetPlayerFromCharacter(m) then bD(m,nil,origin,bX) end
end
end
for model in pairs(au) do
if not bX[model] then df(model) end
end
end
fk()
end
aC=z("ScreenGui",{
Name="RSB_Aim",ResetOnSpawn=false,DisplayOrder=99,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling,Parent=bz,
})
co(aC)
pcall(function() aC.ScreenInsets=Enum.ScreenInsets.DeviceSafeInsets end)
local c9={
OFF=M(88,92,112),ON=M(0,170,205),
LOCK=M(228,52,92),HOLD=M(110,120,160),
}
local bc=c9.ON
local ax=V2(tonumber(O.aimX) or-24,tonumber(O.aimY) or-150)
local eM,fadeVal=os.clock(),0
local function ew() eM=os.clock() end
local aP=z("CanvasGroup",{
Name="Cluster",AP=V2(1,1),Size=UO(104,104),
BT=1,Visible=B.ShowButton,Parent=aC,
})
local cY=z("UIScale",{Scale=B.ButtonScale,Parent=aP})
local bL=z("Frame",{Name="AimRoot",Po=UO(10,4),Size=UO(84,92),BT=1,Parent=aP})
local e0=z("Frame",{Size=UO(84,84),Po=UO(0,10),BC=j.Black,BT=0.6,Parent=bL})
C(e0,42)
local eg=z("Frame",{Size=UO(84,84),Po=UO(0,8),BC=bc:Lerp(j.Black,0.5),Parent=bL})
C(eg,42)
local ai=z("Frame",{Size=UO(84,84),BC=bc,Parent=bL})
C(ai,42)
R(ai,M(255,255,255),M(150,150,160),90)
stroke(ai,j.White,0.55,2)
local fU=stroke(ai,bc,1,3)
local ei=z("Frame",{Size=UN(0.72,0,0.4,0),Po=UN(0.14,0,0,3),BC=j.White,Parent=ai})
C(ei,30)
z("UIGradient",{Transparency=NSn_(0.68,1),Rotation=90,Parent=ei})
local ef=z("Frame",{AP=V2(0.5,0.5),Po=US(0.5,0.5),Size=UN(1,-14,1,-14),BT=1,Parent=ai})
C(ef,40)
stroke(ef,j.White,0.72,1.5)
local bQ=P(ai,"AIM",20,j.White,N,TXA_.Center)
bQ.Position=US(0,0.14)
bQ.Size=US(1,0.4)
bQ.TextStrokeColor3=j.Black
bQ.TextStrokeTransparency=0.7
local dw=P(ai,"ON",12,j.White,FONT_M,TXA_.Center)
dw.Position=US(0,0.55)
dw.Size=US(1,0.26)
local cD=z("UIScale",{Parent=bL})
local function dB()
aP.Position=UN(1,ax.X,1,ax.Y)
end
local function cn(off)
local size=aC.AbsoluteSize
local cs=104*B.ButtonScale
ax=V2(
math.clamp(off.X,-math.max(size.X-cs,4),-4),
math.clamp(off.Y,-math.max(size.Y-cs,4),-4)
)
dB()
end
dB()
function aA()
cY.Scale=B.ButtonScale
aP.Visible=B.ShowButton
cn(ax)
end
local function gi()
cD.Scale=1.16
tw(cD,0.38,{Scale=1},ES_.Back)
end
local function f5()
ew()
gi()
if not B.Enabled then
B.Enabled=true
if B.Mode=="Toggle" then A.toggled=true end
av("Enabled") ac()
F("Aim assist","Turned ON","success")
return
end
if B.Mode=="Hold" then return end
if B.Mode=="Toggle" then
A.toggled=not A.toggled
F("Aim assist",A.toggled and "Turned ON" or "Turned OFF",A.toggled and "success" or "info")
else
B.Enabled=false
av("Enabled") ac()
F("Aim assist","Turned OFF","info")
end
end
local press={input=nil,startPos=nil,startOffset=nil,moved=false}
local gl=z("TextButton",{Size=UO(84,92),BT=1,Text="",ABC=false,ZIndex=10,Parent=bL})
local function eY(input)
return input.UserInputType==UT_.Touch or input.UserInputType==UT_.MouseButton1
end
gl.InputBegan:Connect(function(input)
if not eY(input) then return end
ew()
press.input,press.startPos,press.startOffset,press.moved=input,input.Position,ax,false
tw(ai,0.06,{Po=UO(0,5)})
if B.Mode=="Hold" then A.holding=true end
end)
Q(UIS_.InputChanged:Connect(function(input)
if not press.input then return end
local t=input.UserInputType
if t==UT_.MouseMovement or (t==UT_.Touch and input==press.input) then
local d=V2(input.Position.X-press.startPos.X,input.Position.Y-press.startPos.Y)
if not press.moved and d.Magnitude>14 then
press.moved=true
A.holding=false
end
if press.moved then
ew()
cn(press.startOffset+d)
end
end
end))
Q(UIS_.InputEnded:Connect(function(input)
if not press.input then return end
local t=input.UserInputType
local e7=input==press.input or (t==UT_.MouseButton1 and press.input.UserInputType==UT_.MouseButton1)
if not e7 then return end
tw(ai,0.3,{Po=UO(0,0)},ES_.Back)
if B.Mode=="Hold" then A.holding=false end
if press.moved then
O.aimX,O.aimY=ax.X,ax.Y
W()
else
f5()
end
press.input=nil
end))
local function cF(input)
return (input.UserInputType==eB) or (input.KeyCode==e6)
end
Q(UIS_.InputBegan:Connect(function(input,af)
if af then return end
if input.KeyCode==ey then
B.Enabled=not B.Enabled
av("Enabled") ac() ew()
F("Aim assist",B.Enabled and "Turned ON" or "Turned OFF",B.Enabled and "success" or "info")
return
end
if cF(input) then
A.holding=true
if B.Mode=="Toggle" then A.toggled=not A.toggled end
end
end))
Q(UIS_.InputEnded:Connect(function(input)
if cF(input) then A.holding=false end
end))
Q(UIS_.TouchStarted:Connect(function(touch,af)
if not af and not ar[touch] then
ar[touch]=true
worldTouchCount+=1
end
end))
Q(UIS_.TouchEnded:Connect(function(touch)
if ar[touch] then
ar[touch]=nil
worldTouchCount=math.max(worldTouchCount-1,0)
end
end))
Q(UIS_.WindowFocusReleased:Connect(function()
A.holding=false
press.input=nil
ar,worldTouchCount={},0
end))
local dd="ON"
function an(ad)
if not B.Enabled then return "OFF" end
if A.target then return "LOCK" end
if ad then return "ON" end
if B.Mode=="Hold" then return "HOLD" end
return "OFF"
end
local function cQ(a3,ad,dt)
local k=1-math.exp(-16*dt)
local bw=os.clock()
local gI=not D.reduceMotion
local cU=B.Enabled and B.ShowFOV
br.Visible=cU
if cU then
local d=B.FOV*2
br.Size=UO(d,d)
br.Position=UO(a3.X,a3.Y)
local gH=A.target and j.Bad or (ad and j.Accent or j.Sub)
a2.Color=a2.Color:Lerp(gH,k)
local fG=ad and 0.1 or 0.6
if gI and ad and not A.target then fG+=math.sin(bw*3)*0.08 end
a2.Transparency=a2.Transparency+(fG-a2.Transparency)*k
end
local cG=an(ad)
if cG~=dd then
dd=cG
dw.Text=cG
local c=c9[cG] or c9.ON
bc=c
tw(ai,0.2,{BC=c})
tw(eg,0.2,{BC=c:Lerp(j.Black,0.5)})
tw(fU,0.2,{Color=c,Transparency=(cG=="LOCK") and 0.2 or 1})
end
if B.AutoFade then
local gO=(bw-eM)>3 and not ad and not A.target
fadeVal+=((gO and 0.45 or 0)-fadeVal)*k
else
fadeVal=0
end
aP.GroupTransparency=fadeVal
local t=A.target
if B.ShowMarker and t and t.part and t.part.Parent then
local vp,on=Camera:WorldToViewportPoint(t.part.Position)
if on then
marker.Visible=true
marker.Position=UO(vp.X,vp.Y)
dK.Visible=B.ShowInfo
if B.ShowInfo then
fl.Text=(t.player and t.player.DisplayName or t.model.Name).."  "..math.floor(t.dist).." st"
local frac=t.hum.MaxHealth>0 and math.clamp(t.hum.Health/t.hum.MaxHealth,0,1) or 1
hpFill.Size=US(frac,1)
hpFill.BackgroundColor3=j.Bad:Lerp(j.Good,frac)
end
else
marker.Visible=false
end
else
marker.Visible=false
end
cM.Visible=B.Debug
if B.Debug then
cM.Text=string.format("seen %d dead %d off %d fov %d dist %d wall %d",
aZ.seen,aZ.dead,aZ.off,aZ.fov,aZ.dist,aZ.wall)
end
end
local function fW(dt)
Camera=Workspace.CurrentCamera
if not Camera then return end
local a3=cA()
local ad=bn()
local bw=os.clock()
if ad then
local origin=Camera.CFrame.Position
local fov=B.FOV
local fH=A.target
if fH then
local gN=B.Sticky and B.StickyFOVMultiplier or 1
local info=dS(fH.model,a3,origin,fov*gN,fH.part,false)
if info then info.player=fH.player A.target=info else A.target=nil end
end
if bw-A.lastScan>=dm then
A.lastScan=bw
for key in aZ do aZ[key]=0 end
local aF=d5(a3,origin,fov,A.target and A.target.part)
if aF and (not A.target or aF.model==A.target.model
or aF.score<A.target.score*B.SwitchMargin) then
if not A.target or A.target.model~=aF.model then A.lockedAt=bw end
A.target=aF
end
end
local tg=A.target
if tg then
local e9=B.EngageTime>0 and math.clamp((bw-A.lockedAt)/B.EngageTime,0,1) or 1
eW(a3,c5(tg,origin),dt,e9,tg.px)
end
else
A.target=nil
end
cQ(a3,ad,dt)
eT(dt)
end
RS_:BindToRenderStep(RENDER_NAME,Enum.RenderPriority.Camera.Value+1,function(dt) aB(fW,dt) end)
return B,A,ct,bb,av,ac,aA,an,bn,bt,ay,aC,RENDER_NAME
end)()
local gL={{"Home","home"},{"Player","user"},{"Teleport","tp"},{"Auto Kill","kill"},{"Aim","aim"},{"ESP","esp"},{"Settings","settings"}}
z("UIListLayout",{Padding=UD(0,4),SortOrder=SO_.LayoutOrder,Parent=dk})
local cW,d0,ec,ci,tabHolders={},{},{},{},{}
local function di(name)
if D.currentTab==name then return end
local gm=aO[D.currentTab]
if gm then gm.canvas.Visible=false gm.canvas.GroupTransparency=1 end
D.currentTab=name
local p=aO[name]
p.canvas.Visible=true
p.canvas.Position=UO(0,14)
tw(p.canvas,0.3,{GT=0,Po=UO(0,0)})
for n,b in cW do
local on=(n==name)
tw(b,0.2,{BT=on and 0.5 or 1})
tw(ci[n],0.2,{TC=on and j.Text or j.Sub})
tw(ec[n],0.25,{BT=on and 0 or 1,Size=UO(3,on and 20 or 6)},ES_.Back)
d0[n].SetColor(on and j.Accent or j.Sub)
end
a5.Text=""
end
for i,b5 in ipairs(gL) do
aO[b5[1]]=fL(d6)
local b=z("TextButton",{
Size=UN(1,0,0,40),BC=j.Accent,BT=1,
Text="",TS=14,Font=N,TC=j.Sub,
TX=TXA_.Left,ABC=false,LO=i,Parent=dk,
})
C(b,10)
local tl=z("TextLabel",{
BT=1,Po=UO(42,0),Size=UN(1,-46,1,0),
Text=b5[1],TS=15,Font=N,TC=j.Sub,TX=TXA_.Left,
TTR=Enum.TextTruncate.AtEnd,Parent=b,
})
ci[b5[1]]=tl
local ih=z("Frame",{Size=UO(26,40),Po=UO(8,0),BT=1,Parent=b})
local g=bC(ih,b5[2],18,j.Sub)
local bar=z("Frame",{AP=V2(0,0.5),Po=UN(0,0,0.5,0),Size=UO(3,6),BC=j.Accent,BT=1,Parent=b})
C(bar,2)
J(function(c) bar.BackgroundColor3=c if D.currentTab==b5[1] then g.SetColor(c) end end)
b.MouseEnter:Connect(function() if D.currentTab~=b5[1] then tw(b,0.15,{BT=0.8}) end end)
b.MouseLeave:Connect(function() if D.currentTab~=b5[1] then tw(b,0.2,{BT=1}) end end)
d0[b5[1]],ec[b5[1]],tabHolders[b5[1]]=g,bar,ih
cW[b5[1]]=b
b.Activated:Connect(function() di(b5[1]) end)
end
dU.responsive=function(p)
ee.Size=UN(0,p and 64 or 138,1,-18)
aK.Position=UO(p and 82 or 156,8)
aK.Size=UN(1,p and-92 or-166,1,-18)
for _,l in ci do l.Visible=not p end
for _,h in tabHolders do h.Position=UO(p and 15 or 8,0) end
bU.Text=p and ("RSB  v"..cq) or dZ
bT.Size=UO(p and 104 or 190,16)
b7.Visible=not p
bV.Size=UO(p and 44 or 130,36)
end
local dn=true
local eK=z("Frame",{
Size=UO(70,460),Po=UO(-140,-40),Rotation=18,
BC=j.White,ZIndex=3,Parent=bG,
})
z("UIGradient",{
Transparency=NSn_({NK(0,1),NK(0.5,0.97),NK(1,1)}),
Parent=eK,
})
task.spawn(function()
while dn do
task.wait(7)
if dn and D.open and not D.reduceMotion then
eK.Position=UO(-140,-40)
tw(eK,1.4,{Po=UO(aW.X+80,-40)},ES_.Sine,ED_.InOut)
end
end
end)
aB(function()
local p=aO.Teleport
local T={skipTeam=true,npcs=false,place="Behind",autoMode="Nearest",interval=3,followDist=5,blink=40,btn=true,btnAction="Nearest",btnScale=1}
if type(O.tp)=="table" then
for k,v in O.tp do
if T[k]~=nil and type(T[k])==type(v) then T[k]=v end
end
end
local function aX() O.tp=table.clone(T) W() end
local ca,c7,selected=nil,nil,nil
local I,bh,bf
local function aM()
local out={}
local my=aJ()
if not my then return out end
local origin=my.Position
local function eP(key,name,model,hum,plr)
local r=model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
if r and hum.Health>0 then
out[#out+1]={key=key,name=name,root=r,hum=hum,plr=plr,dist=(r.Position-origin).Magnitude}
end
end
for _,plr in ipairs(Players:GetPlayers()) do
local ch=plr.Character
if plr~=player and ch and not (T.skipTeam and player.Team~=nil and plr.Team==player.Team) then
local hum=ch:FindFirstChildOfClass("Humanoid")
if hum then eP(plr,plr.DisplayName,ch,hum,plr) end
end
end
if T.npcs then
for _,d in ipairs(Workspace:GetDescendants()) do
if d:IsA("Humanoid") then
local m=d.Parent
if m and m:IsA("Model") and m~=player.Character and not Players:GetPlayerFromCharacter(m) then
eP(m,m.Name,m,d,nil)
end
end
end
end
table.sort(out,function(a,b) return a.dist<b.dist end)
return out
end
local function ep(b9,list)
if #list==0 then return nil end
if b9=="Random" then return list[math.random(#list)] end
if b9=="Lowest HP" then
local aF=list[1]
for _,c in ipairs(list) do
if c.hum.Health<aF.hum.Health then aF=c end
end
return aF
end
return list[1]
end
local function cN(cf)
local ch,my=player.Character,aJ()
if not (ch and my) then return false end
ca=my.CFrame
ch:PivotTo(cf)
my.AssemblyLinearVelocity=Vector3.zero
return true
end
local function ev(c)
if not (c.root and c.root.Parent) then return false end
local bj=c.root.CFrame
local cf=bj
if T.place=="Behind" then cf=bj*CFrame.new(0,0,4)
elseif T.place=="Above" then cf=bj+Vector3.new(0,6,0) end
return cN(cf)
end
local function go(b9,text)
local c=ep(b9,aM())
if not c then F("Teleport","No players found","warn") return end
if ev(c) then
selected=c.key
F("Teleport",text.." → "..c.name,"success")
if I then I() end
end
end
local function eS(key)
local model=nil
if typeof(key)=="Instance" then
model=key:IsA("Player") and key.Character or key
end
if not (model and model.Parent) then return nil end
local h=model:FindFirstChildOfClass("Humanoid")
if not h or h.Health<=0 then return nil end
return model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
end
H(p,"Quick teleport")
V(p,{
{Text="Nearest",IconKey="tp",Callback=function() go("Nearest","Nearest") end},
{Text="Random",IconKey="respawn",Callback=function() go("Random","Random") end},
})
V(p,{
{Text="Lowest HP",IconKey="aim",Callback=function() go("Lowest HP","Lowest HP") end},
{Text="Back",IconKey="rejoin",Callback=function()
if ca and cN(ca) then F("Teleport","Returned to previous spot","success")
else F("Teleport","No previous position","warn") end
end},
})
H(p,"Players")
dg(p,"Find player","name…","",function(text,eC)
if not eC or text=="" then return end
local q=text:lower()
for _,plr in ipairs(Players:GetPlayers()) do
if plr~=player and (plr.Name:lower():find(q,1,true) or plr.DisplayName:lower():find(q,1,true)) then
local r=plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
if r and ev({root=r}) then
selected=plr
F("Teleport","→ "..plr.DisplayName,"success")
if I then I() end
else
F("Teleport",plr.DisplayName.." has no character","warn")
end
return
end
end
F("Teleport","Player not found","warn")
end,"Type a name, press Enter to teleport")
local a4=aj(p.scroll,UN(1,0,0,0),nil,14,0.55)
a4.AutomaticSize=AS_.Y
a4.LayoutOrder=p.nextOrder()
table.insert(p.rows,{frame=a4,name="players list teleport nearest"})
z("UIPadding",{PaddingTop=UD(0,8),PaddingBottom=UD(0,8),PaddingLeft=UD(0,8),PaddingRight=UD(0,8),Parent=a4})
local bO=z("Frame",{Size=UN(1,0,0,0),AS=AS_.Y,BT=1,Parent=a4})
z("UIListLayout",{Padding=UD(0,6),SortOrder=SO_.LayoutOrder,Parent=bO})
local eD=P(bO,"No players to teleport to",13,j.Sub,bN,TXA_.Center)
eD.Size=UN(1,0,0,36)
eD.LayoutOrder=100000
local bK={}
local function eQ(c)
local b=z("TextButton",{
Size=UN(1,0,0,44),BC=j.Face,BT=0.45,Text="",ABC=false,Parent=bO,
})
C(b,10)
local st=stroke(b,j.Accent,1,1.5)
local nm=P(b,c.name,14,j.Text,N)
nm.Position=UO(12,0)
nm.Size=UN(0.62,-12,1,0)
local ds=P(b,"",12,j.Sub,FONT_M,TXA_.Right)
ds.AnchorPoint=V2(1,0)
ds.Position=UN(1,-12,0,0)
ds.Size=UN(0.38,0,1,0)
local e={btn=b,name=nm,dist=ds,stroke=st,c=c}
b.Activated:Connect(function()
if ev(e.c) then
selected=e.c.key
F("Teleport","→ "..e.c.name,"success")
I()
end
end)
return e
end
I=function()
local list=aM()
local seen={}
for i=1,math.min(#list,30) do
local c=list[i]
seen[c.key]=true
local e=bK[c.key]
if not e then e=eQ(c) bK[c.key]=e end
e.c=c
e.name.Text=c.name
e.dist.Text=math.floor(c.dist+0.5).." st"
e.btn.LayoutOrder=math.min(math.floor(c.dist),99999)
e.stroke.Color=j.Accent
e.stroke.Transparency=(selected==c.key) and 0.1 or 1
end
for k,e in bK do
if not seen[k] then e.btn:Destroy() bK[k]=nil end
end
eD.Visible=next(bK)==nil
end
V(p,{{Text="Refresh list",IconKey="respawn",Callback=function() I() end}},58)
I()
Q(Players.PlayerAdded:Connect(function() task.delay(1,I) end))
Q(Players.PlayerRemoving:Connect(function() task.delay(0.2,I) end))
task.spawn(function()
while dn do
task.wait(1.2)
if D.currentTab=="Teleport" and D.open and not D.minimized then aB(I) end
end
end)
local a0,bY,bu,acc,facc=false,false,nil,0,0
local function cV()
if (a0 or bY) and not bu then
bu=Q(RS_.Heartbeat:Connect(function(dt)
if a0 then
acc+=dt
if acc>=T.interval then
acc=0
local c=ep(T.autoMode,aM())
if c and ev(c) then selected=c.key end
end
end
if bY then
local r=eS(selected)
if r then
local ch,my=player.Character,aJ()
if ch and my then
ch:PivotTo(r.CFrame*CFrame.new(0,0,T.followDist))
my.AssemblyLinearVelocity=Vector3.zero
end
else
facc+=dt
if facc>0.5 then
facc=0
local c=ep("Nearest",aM())
if c then selected=c.key end
end
end
end
end))
elseif not a0 and not bY and bu then
bu:Disconnect()
bu=nil
end
end
H(p,"Auto teleport")
bf=Toggle(p,"Auto teleport",false,function(v)
a0=v acc=0 cV()
if bh then bh() end
F("Auto teleport",v and ("Every "..T.interval.."s · "..T.autoMode) or "Stopped",v and "success" or "info")
end,"Jumps to a target every few seconds",{icon="tp"})
U(p,"Auto target",{"Nearest","Random","Lowest HP"},T.autoMode,function(v) T.autoMode=v aX() end)
ah(p,"Interval",1,15,T.interval,function(v) T.interval=v aX() end,{suffix=" s",icon="speed"})
Toggle(p,"Follow target",false,function(v)
bY=v facc=0
if v and not eS(selected) then
local c=ep("Nearest",aM())
selected=c and c.key or nil
end
cV()
F("Follow",v and "Following target" or "Stopped",v and "success" or "info")
end,"Stays next to the selected / nearest player",{icon="user"})
ah(p,"Follow distance",2,15,T.followDist,function(v) T.followDist=v aX() end,{suffix=" st",icon="scale"})
H(p,"Floating button")
local bB=V2(tonumber(O.tpX) or-136,tonumber(O.tpY) or-150)
local aI=z("CanvasGroup",{
Name="TPBtn",AP=V2(1,1),Size=UO(92,96),BT=1,
Visible=T.btn,Parent=aC,
})
local fP=z("UIScale",{Scale=T.btnScale,Parent=aI})
local cl=z("Frame",{Po=UO(10,4),Size=UO(72,80),BT=1,Parent=aI})
local fo=z("Frame",{Size=UO(72,72),Po=UO(0,9),BC=j.Black,BT=0.6,Parent=cl})
C(fo,36)
local eN=z("Frame",{Size=UO(72,72),Po=UO(0,7),BC=j.Accent,Parent=cl})
C(eN,36)
local aN=z("Frame",{Size=UO(72,72),BC=j.Accent,Parent=cl})
C(aN,36)
R(aN,M(255,255,255),M(150,150,160),90)
stroke(aN,j.White,0.55,2)
local f2=stroke(aN,j.Good,1,3)
local cw=P(aN,"TP",20,j.White,N,TXA_.Center)
cw.Position,cw.Size=US(0,0.14),US(1,0.4)
cw.TextStrokeColor3,cw.TextStrokeTransparency=j.Black,0.7
local eG=P(aN,"NEAR",11,j.White,FONT_M,TXA_.Center)
eG.Position,eG.Size=US(0,0.55),US(1,0.26)
local fD=z("UIScale",{Parent=cl})
local gV={Nearest="NEAR",Random="RAND",["Low HP"]="LOW",Back="BACK"}
bh=function()
local c=a0 and j.Good or j.Accent
tw(aN,0.2,{BC=c})
tw(eN,0.2,{BC=c:Lerp(j.Black,0.5)})
tw(f2,0.2,{Transparency=a0 and 0.2 or 1})
eG.Text=a0 and "AUTO" or (gV[T.btnAction] or "NEAR")
end
J(function() bh() end)
local function cK(off)
local sz=aC.AbsoluteSize
local cs=96*T.btnScale
bB=V2(math.clamp(off.X,-math.max(sz.X-cs,4),-4),math.clamp(off.Y,-math.max(sz.Y-cs,4),-4))
aI.Position=UN(1,bB.X,1,bB.Y)
end
cK(bB)
local eq=0
local function dF()
eq+=1
local g=eq
tw(aI,0.2,{GT=0})
task.delay(3,function()
if g==eq and not a0 then tw(aI,0.6,{GT=0.45}) end
end)
end
dF()
local function e8()
local a=T.btnAction
if a=="Back" then
if ca and cN(ca) then F("Teleport","Returned to previous spot","success")
else F("Teleport","No previous position","warn") end
else
go(a=="Low HP" and "Lowest HP" or a,a)
end
end
local pr={input=nil,start=nil,off=nil,moved=false,t0=0}
local gq=z("TextButton",{Size=UO(72,80),BT=1,Text="",ABC=false,ZIndex=10,Parent=cl})
gq.InputBegan:Connect(function(input)
if input.UserInputType==UT_.Touch or input.UserInputType==UT_.MouseButton1 then
dF()
pr.input,pr.start,pr.off,pr.moved,pr.t0=input,input.Position,bB,false,os.clock()
tw(aN,0.06,{Po=UO(0,5)})
end
end)
Q(UIS_.InputChanged:Connect(function(input)
if not pr.input then return end
local t=input.UserInputType
if t==UT_.MouseMovement or (t==UT_.Touch and input==pr.input) then
local d=V2(input.Position.X-pr.start.X,input.Position.Y-pr.start.Y)
if not pr.moved and d.Magnitude>14 then pr.moved=true end
if pr.moved then dF() cK(pr.off+d) end
end
end))
Q(UIS_.InputEnded:Connect(function(input)
if not pr.input then return end
local e7=input==pr.input or (input.UserInputType==UT_.MouseButton1 and pr.input.UserInputType==UT_.MouseButton1)
if not e7 then return end
tw(aN,0.3,{Po=UO(0,0)},ES_.Back)
if pr.moved then
O.tpX,O.tpY=bB.X,bB.Y
W()
elseif os.clock()-pr.t0>0.6 then
if bf then bf.Set(not bf.Get()) end
else
e8()
fD.Scale=1.14
tw(fD,0.35,{Scale=1},ES_.Back)
end
pr.input=nil
end))
Toggle(p,"TP button",T.btn,function(v) T.btn=v aX() aI.Visible=v end,"Tap = teleport  |  Hold = auto teleport",{icon="tp"})
U(p,"Button action",{"Nearest","Random","Low HP","Back"},T.btnAction,function(v) T.btnAction=v aX() bh() end)
ah(p,"Button size",0.7,1.5,T.btnScale,function(v) T.btnScale=v fP.Scale=v aX() cK(bB) end,{step=0.05,decimals=2,icon="scale"})
bh()
H(p,"Options")
U(p,"Arrive position",{"Behind","Above","On target"},T.place,function(v) T.place=v aX() end)
Toggle(p,"Skip teammates",T.skipTeam,function(v) T.skipTeam=v aX() I() end)
Toggle(p,"Include NPCs",T.npcs,function(v) T.npcs=v aX() I() end,"Adds humanoid NPCs to targets")
H(p,"Utilities")
V(p,{
{Text="Save spot",IconKey="success",Callback=function()
local my=aJ()
if my then c7=my.CFrame F("Teleport","Position saved","success") end
end},
{Text="Load spot",IconKey="tp",Callback=function()
if c7 and cN(c7) then F("Teleport","Teleported to saved spot","success")
else F("Teleport","No saved position","warn") end
end},
})
V(p,{
{Text="Spawn",IconKey="home",Callback=function()
local sp=player.RespawnLocation
if not sp then
for _,d in ipairs(Workspace:GetDescendants()) do
if d:IsA("SpawnLocation") and d.Enabled then sp=d break end
end
end
if sp and cN(sp.CFrame+Vector3.new(0,5,0)) then F("Teleport","Teleported to spawn","success")
else F("Teleport","No spawn found","warn") end
end},
{Text="Blink",IconKey="fly",Callback=function()
local my,c=aJ(),ck()
if not (my and c) then return end
local dN=c.CFrame.LookVector
local dJ=Vector3.new(dN.X,0,dN.Z)
if dJ.Magnitude>0.01 then cN(my.CFrame+dJ.Unit*T.blink) end
end},
})
ah(p,"Blink distance",5,150,T.blink,function(v) T.blink=v aX() end,{suffix=" st",icon="jump"})
local eH=false
local rp=RaycastParams.new()
rp.FilterType=Enum.RaycastFilterType.Exclude
local function fA(gB)
local ch,my=player.Character,aJ()
if not (ch and my) then return end
rp.FilterDescendantsInstances={ch}
local a9=Workspace:Raycast(gB.Origin,gB.Direction*2000,rp)
if a9 then cN(CFrame.new(a9.Position+Vector3.new(0,3.5,0))*my.CFrame.Rotation) end
end
Q(UIS_.TouchTapInWorld:Connect(function(aQ,af)
if eH and not af then
local c=ck()
if c then fA(c:ScreenPointToRay(aQ.X,aQ.Y)) end
end
end))
Q(UIS_.InputBegan:Connect(function(input,af)
if eH and not af and input.UserInputType==UT_.MouseButton1
and UIS_:IsKeyDown(KC_.LeftControl) then
local c,m=ck(),UIS_:GetMouseLocation()
if c then fA(c:ViewportPointToRay(m.X,m.Y)) end
end
end))
Toggle(p,"Tap to teleport",false,function(v)
eH=v
F("Tap teleport",v and "Tap the ground to teleport" or "Off",v and "success" or "info")
end,"Tap the world to go there (PC: Ctrl + click)",{icon="pin"})
cO(p,"<b>Tips:</b> turn on <b>Auto teleport</b> with <i>Lowest HP</i>, or <b>Follow target</b> after tapping a player in the list. Use <b>Back</b> to return to where you were.")
end)
aB(function()
local p=aO["Auto Kill"]
local K={
range=12,rate=8,search=150,priority="Nearest",move="None",stick=4,
skipTeam=true,npcs=false,face=true,equip=true,touch=true,aura=false,wall=false,
}
if type(O.ak)=="table" then
for k,v in O.ak do
if K[k]~=nil and type(K[k])==type(v) then K[k]=v end
end
end
local function az() O.ak=table.clone(K) W() end
local ft=firetouchinterest
local bu,kills,target,list=nil,0,nil,{}
local cr,fY,cu,noTool=0,0,0,false
local bW,c3
local rp=RaycastParams.new()
rp.FilterType=Enum.RaycastFilterType.Exclude
local function clear(dV,tr,model)
rp.FilterDescendantsInstances={player.Character,model}
return Workspace:Raycast(dV,tr.Position-dV,rp)==nil
end
local function f9(my)
local out,origin={},my.Position
local function eP(model,hum,plr)
local r=model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
if r and hum.Health>0 then
local d=(r.Position-origin).Magnitude
if d<=K.search and (not K.wall or clear(origin,r,model)) then
out[#out+1]={model=model,root=r,hum=hum,dist=d,plr=plr}
end
end
end
for _,plr in ipairs(Players:GetPlayers()) do
local ch=plr.Character
if plr~=player and ch and not (K.skipTeam and player.Team~=nil and plr.Team==player.Team) then
local h=ch:FindFirstChildOfClass("Humanoid")
if h then eP(ch,h,plr) end
end
end
if K.npcs then
for _,d in ipairs(Workspace:GetDescendants()) do
if d:IsA("Humanoid") then
local m=d.Parent
if m and m:IsA("Model") and m~=player.Character and not Players:GetPlayerFromCharacter(m) then
eP(m,d,nil)
end
end
end
end
return out
end
local function fZ(l)
local aF
for _,c in ipairs(l) do
if not aF
or (K.priority=="Lowest HP" and c.hum.Health<aF.hum.Health)
or (K.priority~="Lowest HP" and c.dist<aF.dist) then
aF=c
end
end
return aF
end
local function step(dt)
local ch,my,hum=player.Character,aJ(),ag()
if not (ch and my and hum and hum.Health>0) then return end
local tool=ch:FindFirstChildOfClass("Tool")
if not tool and K.equip then
local bp=player:FindFirstChildOfClass("Backpack")
local t=bp and bp:FindFirstChildOfClass("Tool")
if t then hum:EquipTool(t) tool=t end
end
if target and target.hum.Health<=0 then
if os.clock()-cr<3 then
kills+=1
c3.Set(tostring(kills),j.Good)
end
target=nil
end
cu+=dt
if cu>=0.1 or not target then
cu=0
list=f9(my)
local fF
if target then
for _,c in ipairs(list) do
if c.model==target.model then fF=c break end
end
end
target=fF or fZ(list)
end
if not target or not target.root.Parent then
target=nil
bW.Set("none",j.Sub)
return
end
local tr=target.root
local dist=(tr.Position-my.Position).Magnitude
if K.move=="Stick" or (K.move=="Teleport" and dist>K.range and os.clock()-fY>0.8) then
fY=os.clock()
ch:PivotTo(tr.CFrame*CFrame.new(0,0,K.stick))
my.AssemblyLinearVelocity=Vector3.zero
dist=K.stick
end
if K.face and dist<=K.range then
my.CFrame=CFrame.lookAt(my.Position,Vector3.new(tr.Position.X,my.Position.Y,tr.Position.Z))
end
bW.Set((target.plr and target.plr.DisplayName or target.model.Name).."  "..math.floor(dist).." st",j.Bad)
if dist>K.range then return end
if not tool then
if not noTool then noTool=true F("Auto kill","No tool equipped or in backpack","warn") end
return
end
local bw=os.clock()
if bw-cr<1/K.rate then return end
cr=bw
tool:Activate()
if K.touch and ft then
local dD=tool:FindFirstChild("Handle") or tool:FindFirstChildWhichIsA("BasePart")
if dD then
for _,c in ipairs(K.aura and list or {target}) do
if c.root.Parent and (c.root.Position-my.Position).Magnitude<=K.range then
pcall(function() ft(dD,c.root,0) ft(dD,c.root,1) end)
end
end
end
end
end
H(p,"Auto kill")
Toggle(p,"Auto kill",false,function(v)
if v and not bu then
noTool,cr,cu,target=false,0,0,nil
bu=Q(RS_.Heartbeat:Connect(function(dt) aB(step,dt) end))
elseif not v and bu then
bu:Disconnect()
bu,target=nil,nil
bW.Set("none",j.Sub)
end
F("Auto kill",v and "Started" or "Stopped",v and "success" or "info")
end,"Attacks the chosen target with your equipped tool",{icon="aim"})
bW=a1(p,"Target","none",j.Sub,"aim")
c3=a1(p,"Kills","0",j.Sub,"success")
H(p,"Targeting")
U(p,"Priority",{"Nearest","Lowest HP"},K.priority,function(v) K.priority=v az() end)
ah(p,"Search range",20,500,K.search,function(v) K.search=v az() end,{suffix=" st",icon="scale"})
Toggle(p,"Skip teammates",K.skipTeam,function(v) K.skipTeam=v az() end)
Toggle(p,"Include NPCs",K.npcs,function(v) K.npcs=v az() end)
Toggle(p,"Wall check",K.wall,function(v) K.wall=v az() end,"Ignore targets behind walls")
H(p,"Attack")
ah(p,"Attack range",3,60,K.range,function(v) K.range=v az() end,{suffix=" st",icon="speed"})
ah(p,"Attack rate",1,20,K.rate,function(v) K.rate=v az() end,{suffix=" /s",icon="speed"})
Toggle(p,"Face target",K.face,function(v) K.face=v az() end)
Toggle(p,"Auto equip tool",K.equip,function(v) K.equip=v az() end,"Equips the first tool in your backpack")
Toggle(p,"Touch hits",K.touch,function(v) K.touch=v az() end,
ft and "Registers melee hits (firetouchinterest)" or "Not supported by this executor")
Toggle(p,"Hit all in range",K.aura,function(v) K.aura=v az() end,"Kill-aura style, every target in reach")
H(p,"Movement")
U(p,"Movement",{"None","Stick","Teleport"},K.move,function(v) K.move=v az() end)
ah(p,"Stick distance",2,15,K.stick,function(v) K.stick=v az() end,{suffix=" st",icon="scale"})
V(p,{{Text="Reset kills",IconKey="respawn",Callback=function()
kills=0
c3.Set("0",j.Sub)
end}},58)
cO(p,"<b>Note:</b> it works with tools that react to <i>Activate</i> or touch. Games that validate damage on the server may ignore it. For guns, use it together with the <b>Aim</b> tab.")
end)
local function E(page,key,text,aS,fx)
Bound[key]=Toggle(page,text,B[key],function(v)
B[key]=v
if fx then fx(v) end
ac()
end,aS)
end
local function aR(page,key,text,min,max,step,dec)
Bound[key]=ah(page,text,min,max,B[key],function(v)
B[key]=v ac()
end,{step=step,decimals=dec})
end
do
local p=aO.Home
H(p,"Live status")
Live.fps=a1(p,"FPS","—",j.Good,"fps")
Live.ping=a1(p,"Ping","—",j.Good,"ping")
Live.aim=a1(p,"Aim assist","—",j.Sub,"aim")
cO(p,"Tap the floating <b>AIM</b> button to toggle aim assist. Open the Aim tab for settings.")
end
do
local p=aO.Player
H(p,"Character")
ah(p,"WalkSpeed",16,200,math.clamp(al.Walk,16,200),function(v) bi.WalkSpeed=v aq() end,{icon="speed"})
ah(p,"JumpPower",50,300,math.clamp(al.Jump,50,300),function(v) bi.JumpPower=v aq() end,{icon="jump"})
ah(p,"Field of view",40,120,math.clamp(al.FOV,40,120),function(v) ck().FieldOfView=v end,{icon="camera"})
Toggle(p,"Infinite jump",false,function(v) fv.infJump=v end,nil,{icon="jump"})
H(p,"Fly")
UI.fly=Toggle(p,"Fly",false,function(v)
if v then
if not fa() then UI.fly.Set(false,true) end
else
cz()
end
end,"Move with joystick / WASD",{icon="fly"})
ah(p,"Fly speed",20,250,60,function(v) Fly.speed=v end,{icon="speed"})
local gW=V(p,{{Text="Up",IconKey="up"},{Text="Down",IconKey="down"}})
for i,key in ipairs({"up","down"}) do
local btn=gW[i].Button
btn.MouseButton1Down:Connect(function() Fly[key]=true end)
btn.MouseButton1Up:Connect(function() Fly[key]=false end)
btn.MouseLeave:Connect(function() Fly[key]=false end)
end
end
do
local p=aO.Aim
H(p,"Main")
E(p,"Enabled","Aim assist","Master switch (F6)",function(v)
if v and B.Mode=="Toggle" then A.toggled=true end
end)
U(p,"Mode",{"Toggle","Hold","Always","OnTouch"},B.Mode,function(v)
B.Mode=v
A.holding=false
A.toggled=(v=="Toggle" and B.StartOn)
ac()
F("Mode",bb[v],"info")
end)
U(p,"Aim part",{"Head","Torso","Smart"},B.AimPart,function(v) B.AimPart=v ac() end)
H(p,"Presets")
local c6={}
for _,n in ipairs({"SOFT","BALANCED","STRONG","ULTRA"}) do
table.insert(c6,{Text=n,TextSize=11,Callback=function()
for k,v in ct[n] do B[k]=v av(k) end
ac()
F("Preset",n,"success")
end})
end
V(p,c6)
H(p,"Feel")
aR(p,"FOV","FOV radius",40,400,5,0)
aR(p,"Strength","Strength",0.1,1,0.05,2)
aR(p,"Smoothing","Smoothing",2,40,1,0)
aR(p,"MaxDistance","Max distance",50,1000,10,0)
H(p,"Targeting")
E(p,"TeamCheck","Team check")
E(p,"WallCheck","Wall check")
E(p,"IncludeNPCs","Include NPCs")
E(p,"Sticky","Sticky target")
H(p,"Visuals")
E(p,"ShowFOV","Show FOV circle")
E(p,"ShowMarker","Show target marker")
E(p,"ShowButton","Show AIM button",nil,function() aA() end)
E(p,"Debug","Debug text")
end
do
local p=aO.ESP
H(p,"ESP")
E(p,"ESP","Enable ESP")
E(p,"ESPBoxes","Boxes")
E(p,"ESPTracers","Tracers")
E(p,"ESPHighlight","Highlight (chams)")
E(p,"ESPNames","Names")
E(p,"ESPHealth","Health bar")
E(p,"ESPDistance","Distance")
E(p,"ESPVisible","Visibility colours","Green = visible, red = behind a wall")
E(p,"ESPTeamColors","Team colours","Used when visibility colours are off")
E(p,"ESPNPCs","NPCs")
E(p,"ESPShowTeammates","Show teammates")
U(p,"Tracer origin",{"Bottom","Center","Top"},B.ESPTracerFrom,function(v) B.ESPTracerFrom=v ac() end)
aR(p,"ESPMaxDistance","ESP distance",100,3000,50,0)
end
do
local p=aO.Settings
H(p,"Interface")
local bA={}
for n in cv do table.insert(bA,n) end
table.sort(bA)
dE(p,"Accent colour",bA,O.accent or "Orange",function(v)
eX(cv[v]) O.accent=v W()
end)
local ce={}
for n in aE do table.insert(ce,n) end
table.sort(ce)
dE(p,"Font",ce,ba,function(v) fT(v) O.font=v W() end)
U(p,"Window size",{"Compact","Normal","Full"},
({[0.8]="Compact",[0.9]="Normal",[1]="Full"})[D.userScale] or "Full",function(v)
D.userScale=({Compact=0.8,Normal=0.9,Full=1})[v]
O.size=v W() ap(true)
end)
Toggle(p,"Notifications",D.notifications,function(v) D.notifications=v O.notifications=v W() end)
U(p,"Notification length",{"Short","Normal","Long"},O.notifLen or "Normal",function(v)
D.notifDuration=({Short=2.2,Normal=3.5,Long=6})[v]
O.notifLen=v W()
end)
Toggle(p,"Reduce motion",D.reduceMotion,function(v) D.reduceMotion=v O.reduceMotion=v W() end)
Toggle(p,"Intro animation",O.intro~=false,function(v) O.intro=v W() end,"Ice crystal logo intro on load")
Toggle(p,"Background blur",O.blur~=false,function(v) O.blur=v W() bR() end,"Blurs the game behind the window")
dg(p,"Toggle key","RightShift",D.toggleKey.Name,function(text,_,box)
local ok,kc=pcall(function() return Enum.KeyCode[text] end)
if ok and kc then
D.toggleKey=kc O.key=text W()
F("Toggle key","Set to "..text,"success")
else
box.Text=D.toggleKey.Name
F("Toggle key","Unknown key name","warn")
end
end,"Keyboard shortcut to open / close")
H(p,"Actions")
V(p,{
{Text="Respawn",IconKey="respawn",Callback=function()
local h=ag() if h then h.Health=0 end
end},
{Text="Rejoin",IconKey="rejoin",Callback=function()
pcall(function() TeleportService:Teleport(game.PlaceId,player) end)
end},
})
V(p,{
{Text="Unload RSB",Variant="danger",IconKey="power",Callback=function()
Confirm("Unload RSB?","Everything will be removed and restored.","Unload",function() Unload() end,true)
end},
})
end
local eR=z("BlurEffect",{Name="RSB_Blur",Size=0,Parent=Lighting})
function bR()
local bX=D.open and O.blur~=false
tw(eR,0.4,{Size=bX and 14 or 0})
end
local function aT(v)
if D.intro then return end
D.open=v
bR()
if v then
am.Visible=true
ap(false)
bI.Scale=ab*0.9
bG.GroupTransparency=1
tw(bI,0.4,{Scale=ab},ES_.Back)
tw(bG,0.3,{GT=0})
else
tw(bG,0.2,{GT=1})
tw(bI,0.2,{Scale=ab*0.92})
task.delay(0.22,function() if not D.open then am.Visible=false end end)
end
end
dI("close",12,j.Bad,function() aT(false) end)
dI("scale",52,j.Sub,function() D.maximized=not D.maximized ap(true) end)
dI("minus",92,j.Sub,function()
D.minimized=not D.minimized
if not D.minimized then main.Visible=true end
ap(true)
if D.minimized then
task.delay(0.35,function() if D.minimized then main.Visible=false end end)
end
end)
do
local b2=UIS_.TouchEnabled and 54 or 46
local CK=ColorSequenceKeypoint.new
bk=z("TextButton",{Name="Orb",AP=V2(0.5,0),Size=UO(b2,b2),Po=UN(0.5,0,0,bl()+8),BT=1,Text="",ABC=false,Parent=ek})
local sc=z("UIScale",{Parent=bk})
local glow=z("Frame",{AP=V2(0.5,0.5),Po=US(0.5,0.5),Size=UN(1,14,1,14),BC=j.Accent,BT=0.84,Parent=bk})
C(glow,200)
local ring=z("Frame",{Size=US(1,1),BC=j.White,Parent=bk})
C(ring,200)
local rg=z("UIGradient",{Parent=ring})
local core=z("Frame",{AP=V2(0.5,0.5),Po=US(0.5,0.5),Size=UN(1,-6,1,-6),BC=M(10,16,26),Parent=bk})
C(core,200)
z("UIGradient",{Color=CSn_(M(34,52,74),M(6,10,18)),Rotation=90,Parent=core})
local mono=z("TextLabel",{Size=US(1,1),BT=1,Text="RSB",TS=math.floor(b2*0.3),Font=Enum.Font.GothamBlack,TC=j.White,Parent=core})
local mg=z("UIGradient",{Rotation=90,Parent=mono})
local logo=z("ImageLabel",{AP=V2(0.5,0.5),Po=US(0.5,0.5),Size=US(0.84,0.84),BT=1,ST=Enum.ScaleType.Fit,Visible=false,Parent=core})
local dot=z("Frame",{AP=V2(0.5,0.5),Po=UN(0.86,0,0.86,0),Size=UO(11,11),BC=j.Sub,Parent=bk})
C(dot,6)
stroke(dot,M(8,12,20),0,2)
J(function(c)
glow.BackgroundColor3=c
rg.Color=CSn_({CK(0,c),CK(0.3,M(196,236,255)),CK(0.5,c),CK(0.8,M(120,190,236)),CK(1,c)})
mg.Color=CSn_(c:Lerp(j.White,0.72),c)
end)
task.spawn(function()
local function try(id)
logo.Image=id
local ok=false
pcall(function() CP_:PreloadAsync({logo},function(_,s) ok=(s==Enum.AssetFetchStatus.Success) end) end)
return ok
end
if not bo then
local d=resolveLogo()
if d and try(d) then bo=d end
end
if not bo then
for _,id in fd do
for _,f in {"rbxassetid://%s","rbxthumb://type=Asset&id=%s&w=150&h=150"} do
local u=string.format(f,id)
if try(u) then bo=u break end
end
if bo then break end
end
end
if bo then logo.Image=bo logo.Visible=true mono.Visible=false end
end)
if not D.reduceMotion then
TwS_:Create(rg,TIn_(5,ES_.Linear,ED_.Out,-1),{Rotation=360}):Play()
TwS_:Create(glow,TIn_(1.7,ES_.Sine,ED_.InOut,-1,true),{Size=UN(1,26,1,26)}):Play()
end
bk.MouseEnter:Connect(function() tw(sc,0.18,{Scale=1.1},ES_.Back) end)
bk.MouseLeave:Connect(function() tw(sc,0.2,{Scale=1}) end)
bk.InputBegan:Connect(function(i)
if i.UserInputType==UT_.MouseButton1 or i.UserInputType==UT_.Touch then tw(sc,0.08,{Scale=0.9}) end
end)
bk.InputEnded:Connect(function(i)
if i.UserInputType==UT_.MouseButton1 or i.UserInputType==UT_.Touch then tw(sc,0.18,{Scale=1},ES_.Back) end
end)
local lo
Q(RS_.Heartbeat:Connect(function()
if lo==D.open then return end
lo=D.open
tw(dot,0.25,{BC=D.open and j.Good or j.Sub})
end))
dU.orbPop=function()
sc.Scale=0
tw(sc,0.5,{Scale=1},ES_.Back)
end
end
do
local ds,dp,moved
bk.InputBegan:Connect(function(i)
if i.UserInputType==UT_.MouseButton1 or i.UserInputType==UT_.Touch then
ds,dp,moved=i.Position,bk.Position,false
i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then ds=nil end end)
end
end)
Q(UIS_.InputChanged:Connect(function(i)
if ds and (i.UserInputType==UT_.MouseMovement or i.UserInputType==UT_.Touch) then
local d=i.Position-ds
if d.Magnitude>8 then moved=true end
if moved then
D.dockMoved=true
bk.Position=UN(dp.X.Scale,dp.X.Offset+d.X,dp.Y.Scale,dp.Y.Offset+d.Y)
end
end
end))
bk.Activated:Connect(function()
if moved then moved=false return end
aT(not D.open)
end)
end
Q(UIS_.InputBegan:Connect(function(input,af)
if not af and input.KeyCode==D.toggleKey then aT(not D.open) end
end))
local acc,frames=0,0
Q(RS_.Heartbeat:Connect(function(dt)
frames+=1 acc+=dt
if acc<0.5 then return end
local fps=math.floor(frames/acc+0.5)
frames,acc=0,0
Live.fps.Set(fps.." FPS",fps>=50 and j.Good or (fps>=30 and j.Warn or j.Bad))
local ping=0
pcall(function() ping=math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()+0.5) end)
Live.ping.Set(ping.." ms",ping<120 and j.Good or (ping<250 and j.Warn or j.Bad))
bT.Text=D.portrait and string.format("%d FPS · %d ms",fps,ping) or string.format("v%s · %d FPS · %d ms",cq,fps,ping)
local s=an(bn())
Live.aim.Set(s,s=="LOCK" and j.Bad or (s=="ON" and j.Good or j.Sub))
end))
Unload=function()
dn=false
pcall(function() RS_:UnbindFromRenderStep(RENDER_NAME) end)
for _,c in fB do pcall(function() c:Disconnect() end) end
cz()
bt()
pcall(function()
Workspace.Gravity=al.Gravity
local c=ck() if c then c.FieldOfView=al.FOV end
local h=ag()
if h then h.WalkSpeed=al.Walk h.JumpPower=al.Jump end
end)
pcall(function() eR:Destroy() end)
for _,g in {ek,ay,aC} do pcall(function() g:Destroy() end) end
eF.RSB_Unload=nil
end
eF.RSB_Unload=Unload

dU.intro=function(onDone)
local scr=ek.AbsoluteSize
if scr.X<50 or scr.Y<50 then
local cam=ck()
scr=cam and cam.ViewportSize or V2(800,600)
end
local rm,A=D.reduceMotion,j.Accent
local I1,I2,I3=M(228,246,255),M(150,210,242),M(64,116,160)
local CK,ES,rnd=ColorSequenceKeypoint.new,Enum.EasingStyle,Random.new()
local sk=false
local ly=z("Frame",{Name="Intro",Size=US(1,1),BC=M(10,22,40),BT=1,ZIndex=200,Active=true,Parent=ek})
z("UIGradient",{Color=CSn_(M(12,26,46),M(2,5,10)),Rotation=90,Parent=ly})
tw(ly,0.4,{BT=0.02})
z("TextButton",{Size=US(1,1),BT=1,Text="",ZIndex=260,Parent=ly}).Activated:Connect(function() sk=true end)
local function wt(t)
if rm then t=t*0.3 end
local e=os.clock()+t
while os.clock()<e and not sk and ly.Parent do task.wait() end
end
local function grad(f,c0,c1,r) return z("UIGradient",{Color=CSn_(c0,c1),Rotation=r or 90,Parent=f}) end
local edges={}
for _,e in {{UN(0,0,0,0),V2(0,0),UN(1,0,0,0),UN(1,0,0.2,0),90},{UN(0,0,1,0),V2(0,1),UN(1,0,0,0),UN(1,0,0.2,0),270},{UN(0,0,0,0),V2(0,0),UN(0,0,1,0),UN(0.1,0,1,0),0},{UN(1,0,0,0),V2(1,0),UN(0,0,1,0),UN(0.1,0,1,0),180}} do
local f=z("Frame",{Po=e[1],AP=e[2],Size=e[3],BC=I1,Parent=ly})
z("UIGradient",{Transparency=NSn_({NK(0,0.4),NK(0.45,0.8),NK(1,1)}),Rotation=e[5],Parent=f})
edges[#edges+1]={f,e[4]}
end
local snow={}
for i=1,(rm and 12 or 40) do
local s=rnd:NextNumber(2,5)
local x,y=rnd:NextNumber(0,scr.X),rnd:NextNumber(-20,scr.Y)
local f=z("Frame",{Size=UO(s,s),Po=UO(x,y),BC=I1,BT=rnd:NextNumber(0.25,0.7),Parent=ly})
C(f,3)
snow[i]={f=f,x=x,y=y,v=rnd:NextNumber(18,52)*(s/3),p=rnd:NextNumber(0,6.28),w=rnd:NextNumber(8,26)}
end
local conn
conn=RS_.RenderStepped:Connect(function(dt)
if not ly.Parent then conn:Disconnect() return end
for _,p in snow do
p.y+=p.v*dt
p.p+=dt*1.4
if p.y>scr.Y+6 then p.y=-6 p.x=rnd:NextNumber(0,scr.X) end
p.f.Position=UO(p.x+math.sin(p.p)*p.w,p.y)
end
end)
Q(conn)
local sc=math.clamp(math.min(scr.X*0.94/460,scr.Y*0.8/380),0.5,2.2)
local stage=z("CanvasGroup",{AP=V2(0.5,0.5),Po=US(0.5,0.5),Size=UO(460,380),BT=1,GT=1,Parent=ly})
local ssc=z("UIScale",{Scale=sc,Parent=stage})
local glow=z("Frame",{AP=V2(0.5,0.5),Po=UO(230,165),Size=UO(340,220),BC=A,BT=1,Parent=stage})
C(glow,150)
local function shake(a)
if rm then return end
task.spawn(function()
for _=1,6 do
if not ly.Parent then return end
stage.Position=UN(0.5,rnd:NextInteger(-a,a),0.5,rnd:NextInteger(-a,a))
task.wait(0.025)
end
stage.Position=US(0.5,0.5)
end)
end
local function flash(x,y)
local f=z("Frame",{AP=V2(0.5,0.5),Po=UO(x,y),Size=UO(60,60),BC=j.White,BT=0.35,Parent=stage})
C(f,100)
tw(f,0.45,{Size=UO(180,180),BT=1})
task.delay(0.5,function() f:Destroy() end)
end
local reveal,idle
local lid=resolveLogo()
if lid then
local img=z("ImageLabel",{AP=V2(0.5,0.5),Po=UO(230,150),Size=UO(290,290),BT=1,Image=lid,ST=Enum.ScaleType.Fit,IT=1,Parent=stage})
local isc=z("UIScale",{Scale=0.7,Parent=img})
reveal=function()
tw(img,0.7,{IT=0})
tw(isc,0.9,{Scale=1},ES.Back)
wt(0.5)
flash(230,150)
shake(3)
wt(0.6)
end
idle=function()
if rm then return end
TwS_:Create(img,TIn_(2.2,ES.Sine,ED_.InOut,-1,true),{Position=UO(230,142)}):Play()
end
else
local sh,ds,ic,lt={},{},{},{}
local function spike(bx,by,a,w,h,dl)
local r=math.rad(a)
local f=z("Frame",{AP=V2(0.5,0.5),Po=UO(bx,by),Size=UO(w,0),Rotation=a,BC=I1,Parent=stage})
z("UIGradient",{Color=CSn_({CK(0,I1),CK(0.55,I2),CK(1,I3)}),Rotation=90,Parent=f})
local t=z("Frame",{AP=V2(0.5,0.5),Po=UN(0.5,0,0,0),Size=UO(w*0.7,w*0.7),Rotation=45,BC=I1,Parent=f})
sh[#sh+1]={f,UO(w,h),UO(bx+math.sin(r)*h/2,by-math.cos(r)*h/2),dl}
end
for _,g in {-1,1} do
for i,d in {{44,24,54},{80,40,44},{116,54,36},{150,64,28}} do spike(230+g*d[1],90,g*d[2],10,d[3],0.08+i*0.05) end
for i,d in {{116,28,34},{150,48,26}} do spike(230+g*d[1],250,180-g*d[2],9,d[3],0.25+i*0.05) end
end
local plate=z("Frame",{AP=V2(0.5,0.5),Po=UO(230,170),Size=UO(0,0),BC=M(14,28,44),Parent=stage})
C(plate,10)
grad(plate,M(30,58,84),M(6,12,22))
local ps=z("UIStroke",{Color=I1,Thickness=3,Parent=plate})
local pg=z("UIGradient",{Color=CSn_({CK(0,I1),CK(0.5,I3),CK(1,I1)}),Parent=ps})
for _,d in {{230,82,56},{60,170,34},{400,170,34},{230,258,34}} do
local f=z("Frame",{AP=V2(0.5,0.5),Po=UO(d[1],d[2]),Size=UO(0,0),Rotation=45,BC=I1,Parent=stage})
C(f,3)
grad(f,I1,I3,45)
stroke(f,I1,0.25,2)
ds[#ds+1]={f,d[3]}
end
for i,x in {96,122,152,182,208,252,278,308,338,364} do
local w,h=rnd:NextInteger(5,9),rnd:NextInteger(18,40)
local f=z("Frame",{AP=V2(0.5,0),Po=UO(x,254),Size=UO(w,0),BC=I1,Parent=stage})
C(f,w//2)
grad(f,I1,I2)
ic[i]={f,UO(w,h)}
end
local CX={138,230,322}
for i,ch in ipairs({"R","S","B"}) do
local cell=z("CanvasGroup",{AP=V2(0.5,0.5),Po=UO(CX[i],40),Size=UO(150,170),BT=1,GT=1,Parent=stage})
local us=z("UIScale",{Scale=1.8,Parent=cell})
local function lab(c,t)
return z("TextLabel",{Size=US(1,1),BT=1,Text=ch,TS=100,Font=Enum.Font.GothamBlack,TC=c,TT=t,Parent=cell})
end
local gl=lab(A,0.72)
z("UIStroke",{ASM=Enum.ApplyStrokeMode.Contextual,Color=A,Transparency=0.72,Thickness=14,Parent=gl})
local m=lab(j.White,0)
z("UIGradient",{Color=CSn_({CK(0,A:Lerp(j.White,0.72)),CK(0.4,A),CK(1,A:Lerp(j.Black,0.42))}),Rotation=90,Parent=m})
z("UIStroke",{ASM=Enum.ApplyStrokeMode.Contextual,Color=M(255,238,215),Transparency=0.15,Thickness=2.5,Parent=m})
local s=lab(j.White,0)
local sg=z("UIGradient",{Transparency=NSn_({NK(0,1),NK(0.42,1),NK(0.5,0.1),NK(0.58,1),NK(1,1)}),Rotation=25,Offset=V2(-1.2,0),Parent=s})
lt[i]={cell,us,gl,sg}
end
reveal=function()
tw(plate,0.8,{Size=UO(340,176)},ES.Quint)
for _,s in sh do task.delay(s[4],function() tw(s[1],0.55,{Size=s[2],Po=s[3]},ES.Back) end) end
for i,d in ds do task.delay(0.2+i*0.07,function() tw(d[1],0.5,{Size=UO(d[2],d[2])},ES.Back) end) end
wt(0.45)
for i,L in lt do
task.spawn(function()
wt((i-1)*0.17)
tw(L[1],0.55,{Po=UO(CX[i],170),GT=0},ES.Quint)
tw(L[2],0.55,{Scale=1},ES.Quint)
wt(0.4)
if ly.Parent then flash(CX[i],170) shake(3) end
end)
end
wt(1.0)
for i,c in ic do task.delay(i*0.05,function() tw(c[1],0.7,{Size=c[2]},ES.Quint) end) end
wt(0.3)
end
idle=function()
if rm then return end
for i,L in lt do
TwS_:Create(L[4],TIn_(1.3,ES.Sine,ED_.InOut,-1,false,0.9+i*0.12),{Offset=V2(1.2,0)}):Play()
TwS_:Create(L[3],TIn_(1.6,ES.Sine,ED_.InOut,-1,true),{TextTransparency=0.9}):Play()
end
TwS_:Create(pg,TIn_(6,ES.Linear,ED_.Out,-1),{Rotation=360}):Play()
end
end
local function txt(t,size,font,c,x,y,w,h,al)
return z("TextLabel",{BT=1,Text=t,TS=size,Font=font,TC=c,TT=1,TX=al or TXA_.Left,Po=UO(x,y),Size=UO(w,h),Parent=stage})
end
local sub=txt("H U B    ·    V"..cq,15,N,I2,50,302,360,20,TXA_.Center)
local stg=txt("",12,FONT_M,I2,80,328,220,16)
local pc=txt("000%",12,FONT_M,j.White,300,328,80,16,TXA_.Right)
local track=z("Frame",{Po=UO(80,350),Size=UO(300,6),BC=M(14,26,40),BT=1,Parent=stage})
C(track,3)
local ts_=stroke(track,I3,1,1)
local fill=z("Frame",{Size=UO(0,6),BC=j.White,BT=1,Parent=track})
C(fill,3)
grad(fill,A,A:Lerp(j.White,0.65),0)
local ST={{20,"CHILLING THE CORE"},{45,"FORMING CRYSTALS"},{75,"LOADING MODULES"},{100,"POLISHING THE ICE"},{101,"READY"}}
local function prog(q)
local pct=math.floor(q*100+0.5)
fill.Size=UO(math.floor(300*q),6)
pc.Text=string.format("%03d%%",pct)
local st="READY"
for _,x in ST do if pct<x[1] then st=x[2] break end end
stg.Text="> "..st
end
task.spawn(function()
tw(stage,0.35,{GT=0})
for _,e in edges do tw(e[1],1.2,{Size=e[2]},ES.Quint) end
tw(glow,1,{BT=0.86})
wt(0.15)
reveal()
idle()
for _,l in {sub,stg,pc} do tw(l,0.4,{TT=0}) end
tw(track,0.4,{BT=0.2})
tw(ts_,0.4,{Transparency=0.5})
tw(fill,0.4,{BT=0})
prog(0)
local dur,t0=rm and 0.5 or 2.2,os.clock()
while not sk and ly.Parent do
local q=(os.clock()-t0)/dur
if q>=1 then break end
prog(1-(1-q)*(1-q))
task.wait()
end
prog(1)
wt(0.35)
if not ly.Parent then return end
local ox,oy=scr.X/2,scr.Y/2-20*sc
local fl=z("Frame",{Size=US(1,1),BC=I1,BT=0.55,ZIndex=50,Parent=ly})
tw(fl,0.6,{BT=1})
for i=1,18 do
local a,d=rnd:NextNumber(0,math.pi*2),rnd:NextNumber(140,380)*sc
local f=z("Frame",{AP=V2(0.5,0.5),Po=UO(ox,oy),Size=UO(rnd:NextInteger(4,9),rnd:NextInteger(12,34)),Rotation=math.deg(a)+90,BC=(i%3==0) and A:Lerp(j.White,0.5) or I1,ZIndex=40,Parent=ly})
tw(f,0.8,{Po=UO(ox+math.cos(a)*d,oy+math.sin(a)*d),BT=1},ES.Quint)
end
tw(ssc,0.6,{Scale=sc*1.18},ES.Quint)
tw(stage,0.5,{GT=1})
for _,e in edges do tw(e[1],0.7,{BT=1}) end
for _,p in snow do tw(p.f,0.5,{BT=1}) end
tw(ly,0.6,{BT=1})
task.wait(0.3)
if ly.Parent then aB(onDone) end
task.wait(0.8)
if ly.Parent then ly:Destroy() end
end)
end
di("Home")
D.portrait=nil
D.open=false
ap(false)
dU.boot=function()
D.intro=false
if bk then bk.Visible=true end
if dU.orbPop then dU.orbPop() end
aT(true)
F("RSB Hub","Loaded v"..cq,"success")
end
if O.intro==false then
dU.boot()
else
am.Visible=false
if bk then bk.Visible=false end
D.intro=true
dU.intro(dU.boot)
end
