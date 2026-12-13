local P,RS,UIS,Rep,TS,Deb=game:GetService("Players"),game:GetService("RunService"),game:GetService("UserInputService"),game:GetService("ReplicatedStorage"),game:GetService("TweenService"),game:GetService("Debris")
local LP,Cam,ZV=P.LocalPlayer,workspace.CurrentCamera,Vector3.new(0,0,0)
if LP.PlayerGui:FindFirstChild("FH") then LP.PlayerGui.FH:Destroy() end
local function new(c,p,t) local i=Instance.new(c,p) for k,v in pairs(t or {}) do i[k]=v end return i end
local G=new("ScreenGui",LP:WaitForChild("PlayerGui"),{Name="FH",ResetOnSpawn=false})
local T=new("TextButton",G,{Size=UDim2.new(0,40,0,40),Position=UDim2.new(0.92,0,0.45,0),BackgroundColor3=Color3.fromRGB(35,16,20),TextColor3=Color3.fromRGB(235,65,75),Font=Enum.Font.GothamBlack,TextSize=13,Text="HUB",Active=true,Draggable=true}) new("UICorner",T,{CornerRadius=UDim.new(1,0)})
local M=new("Frame",G,{Size=UDim2.new(0,420,0,250),Position=UDim2.new(0.5,-210,0.5,-125),BackgroundColor3=Color3.fromRGB(26,14,17),Active=true,Draggable=true}) new("UICorner",M)
T.MouseButton1Click:Connect(function() M.Visible=not M.Visible end)
local S=new("Frame",M,{Size=UDim2.new(0,95,1,-10),Position=UDim2.new(0,5,0,5),BackgroundColor3=Color3.fromRGB(34,18,22)}) new("UICorner",S) new("UIListLayout",S,{Padding=UDim.new(0,4)})
local C=new("Frame",M,{Size=UDim2.new(1,-110,1,-10),Position=UDim2.new(0,105,0,5),BackgroundTransparency=1})
local cfg={god=false,grab=false,burn=false,fling=false,void=false,wsOn=false,ws=100,flyOn=false,fs=60,ij=false,nc=false,gh=false,fp=false,th=false,tp=1500,sp=false,rb=false,tgt="",tr="none"}
local pgs,tb,trB,bv,bg,ang,tk={},{},{},nil,nil,0,0
local function tab(n)
	local b=new("TextButton",S,{Size=UDim2.new(1,0,0,30),BackgroundColor3=Color3.fromRGB(45,24,28),TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=11,Text=n}) new("UICorner",b)
	local p=new("ScrollingFrame",C,{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Visible=false,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),ScrollBarThickness=2}) new("UIListLayout",p,{Padding=UDim.new(0,4)})
	pgs[n]=p tb[n]=b b.MouseButton1Click:Connect(function() for k,v in pairs(pgs) do v.Visible=k==n tb[k].BackgroundColor3=k==n and Color3.fromRGB(205,42,52) or Color3.fromRGB(45,24,28) end end) return p
end
local function tog(p,tx,k,cb)
	local b=new("TextButton",p,{Size=UDim2.new(1,-4,0,28),BackgroundColor3=Color3.fromRGB(44,22,26),TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=11,Text=tx.." [OFF]"}) new("UICorner",b)
	b.MouseButton1Click:Connect(function() cfg[k]=not cfg[k] b.Text=tx..(cfg[k] and " [ON]" or " [OFF]") b.BackgroundColor3=cfg[k] and Color3.fromRGB(205,42,52) or Color3.fromRGB(44,22,26) if cb then cb(cfg[k]) end end)
end
local function stp(p,tx,k,mn,mx,st)
	local f=new("Frame",p,{Size=UDim2.new(1,-4,0,30),BackgroundColor3=Color3.fromRGB(44,22,26)}) new("UICorner",f)
	local l=new("TextLabel",f,{Size=UDim2.new(0.6,0,1,0),Position=UDim2.new(0,8,0,0),BackgroundTransparency=1,Text=tx..": "..cfg[k],TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=11,TextXAlignment=0})
	local m=new("TextButton",f,{Size=UDim2.new(0,24,0,20),Position=UDim2.new(1,-54,0.5,-10),BackgroundColor3=Color3.fromRGB(70,35,40),Text="-",TextColor3=Color3.new(1,1,1)}) new("UICorner",m)
	local pl=new("TextButton",f,{Size=UDim2.new(0,24,0,20),Position=UDim2.new(1,-26,0.5,-10),BackgroundColor3=Color3.fromRGB(205,42,52),Text="+",TextColor3=Color3.new(1,1,1)}) new("UICorner",pl)
	m.MouseButton1Click:Connect(function() cfg[k]=math.max(mn,cfg[k]-st) l.Text=tx..": "..cfg[k] end) pl.MouseButton1Click:Connect(function() cfg[k]=math.min(mx,cfg[k]+st) l.Text=tx..": "..cfg[k] end)
end
local function ch() local c=LP.Character return c,c and c:FindFirstChild("Humanoid"),c and c:FindFirstChild("HumanoidRootPart") end
local function getT() local s=cfg.tgt:lower() if s~="" then for _,pl in ipairs(P:GetPlayers()) do if pl~=LP and (pl.Name:lower():sub(1,#s)==s or pl.DisplayName:lower():sub(1,#s)==s) then return pl end end end end
local function setFly(on)
	if bv then bv:Destroy() bv=nil end if bg then bg:Destroy() bg=nil end
	local _,h,r=ch() if h then h.PlatformStand=on end
	if on and r then bv=new("BodyVelocity",r,{MaxForce=Vector3.new(9e9,9e9,9e9),Velocity=ZV}) bg=new("BodyGyro",r,{MaxTorque=Vector3.new(9e9,9e9,9e9),P=9e4,CFrame=r.CFrame}) end
end
local function setTr(id,b,tx)
	local _,h,r=ch() if h then h.PlatformStand=false h.Sit=false end if r then r.Anchored=false r.AssemblyLinearVelocity=ZV r.AssemblyAngularVelocity=ZV end
	for _,v in pairs(trB) do v.b.Text=v.t v.b.BackgroundColor3=Color3.fromRGB(44,22,26) end
	if cfg.tr==id or id=="none" then cfg.tr="none" return end cfg.tr=id if b then b.Text=tx.." [ON]" b.BackgroundColor3=Color3.fromRGB(205,42,52) end
end
local function blast(pos)
	local ti=TweenInfo.new(0.55,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
	local c1=new("Part",workspace,{Anchored=true,CanCollide=false,Shape=0,Material=288,Color=Color3.fromRGB(255,45,70),Size=Vector3.new(2,2,2),Position=pos}) new("PointLight",c1,{Color=c1.Color,Range=24,Brightness=5})
	local c2=new("Part",workspace,{Anchored=true,CanCollide=false,Shape=2,Material=288,Color=Color3.fromRGB(255,230,235),Size=Vector3.new(0.4,3,3),CFrame=CFrame.new(pos):ToWorldSpace(CFrame.Angles(0,0,1.57))})
	TS:Create(c1,ti,{Size=Vector3.new(24,24,24),Transparency=1}):Play() TS:Create(c2,ti,{Size=Vector3.new(0.2,34,34),Transparency=1}):Play() Deb:AddItem(c1,0.6) Deb:AddItem(c2,0.6)
end
local dT,pT,tT,trT=tab("Defense"),tab("Player"),tab("Telekinesis"),tab("Trolls")
tog(dT,"God Mode","god") tog(dT,"Anti-Grab","grab") tog(dT,"Anti-Burn","burn") tog(dT,"Anti-Fling","fling") tog(dT,"Anti-Void","void")
tog(pT,"Walkspeed","wsOn",function(on) if not on then local _,h=ch() if h then h.WalkSpeed=16 end end end) stp(pT,"Speed","ws",16,400,20)
tog(pT,"Fly","flyOn",setFly) stp(pT,"Fly Speed","fs",20,300,20) tog(pT,"Inf Jump","ij") tog(pT,"Noclip","nc")
tog(pT,"Ghost Mode","gh",function(on) local c=ch() if c then for _,v in ipairs(c:GetDescendants()) do if (v:IsA("BasePart") and v.Name~="HumanoidRootPart") or v:IsA("Decal") then v.Transparency=on and 0.75 or 0 end end end end)
tog(pT,"First Person","fp",function(on) LP.CameraMode=on and 1 or 0 end)
tog(tT,"Throw Strength","th") stp(tT,"Throw Power","tp",100,1500,50) tog(tT,"Spin Grab","sp") tog(tT,"Rainbow Line","rb")
local bx=new("TextBox",trT,{Size=UDim2.new(1,-4,0,26),BackgroundColor3=Color3.fromRGB(44,22,26),PlaceholderText="Target...",Text="",TextColor3=Color3.new(1,1,1),TextSize=11}) new("UICorner",bx)
bx:GetPropertyChangedSignal("Text"):Connect(function() cfg.tgt=bx.Text end)
for _,v in ipairs({{"none","STOP ALL",true},{"orbit","Helicopter Orbit"},{"sit","Head Sit"},{"stalk","Stalker"},{"block","Body Block"},{"bang","Classic Thrust"},{"fling","Spin Fling"},{"floor","Floor Worm"},{"tornado","Tornado"},{"seizure","Ragdoll Flop"},{"fake","Fake Lag"},{"tpall","Orbit ALL"}}) do
	local b=new("TextButton",trT,{Size=UDim2.new(1,-4,0,26),BackgroundColor3=v[3] and Color3.fromRGB(150,35,35) or Color3.fromRGB(44,22,26),TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=11,Text=v[2]}) new("UICorner",b)
	if not v[3] then trB[v[1]]={b=b,t=v[2]} end b.MouseButton1Click:Connect(function() setTr(v[1],b,v[2]) end)
end
new("TextButton",trT,{Size=UDim2.new(1,-4,0,26),BackgroundColor3=Color3.fromRGB(44,22,26),TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=11,Text="Jump Scare TP"}).MouseButton1Click:Connect(function() local t=getT() local _,_,r=ch() local tr=t and t.Character and t.Character:FindFirstChild("HumanoidRootPart") if r and tr then r.CFrame=tr.CFrame:ToWorldSpace(CFrame.new(0,0,-2)):ToWorldSpace(CFrame.Angles(0,3.14,0)) end end)
new("TextButton",trT,{Size=UDim2.new(1,-4,0,26),BackgroundColor3=Color3.fromRGB(44,22,26),TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=11,Text="Instant Trip"}).MouseButton1Click:Connect(function() local _,h=ch() if h then h:ChangeState(0) end end)
tb["Defense"].BackgroundColor3=Color3.fromRGB(205,42,52) pgs["Defense"].Visible=true
UIS.JumpRequest:Connect(function() if cfg.ij then local _,h=ch() if h then h:ChangeState(3) end end end)
workspace.ChildAdded:Connect(function(o)
	if o.Name=="GrabParts" and cfg.th then
		local gp=o:FindFirstChild("GrabPart") local w=gp and gp:FindFirstChild("WeldConstraint") local pt=w and w.Part1
		o.AncestryChanged:Connect(function(_,par) if not par and pt and cfg.th then local p0=pt.Position local v=new("BodyVelocity",pt,{MaxForce=Vector3.new(9e9,9e9,9e9),Velocity=Cam.CFrame.LookVector*cfg.tp}) Deb:AddItem(v,0.25) if cfg.tp>=1500 and pt.Parent and pt.Parent:FindFirstChildOfClass("Humanoid") then blast(p0) end end end)
	end
end)
local lHP,sEvt=100,Rep:FindFirstChild("CharacterEvents") and Rep.CharacterEvents:FindFirstChild("Struggle")
RS.Heartbeat:Connect(function(dt)
	local c,h,r=ch() if not (c and h and r) then return end ang=ang+(dt*28)
	if cfg.god then h.MaxHealth=math.huge h.Health=math.huge h:SetStateEnabled(15,false) end
	if cfg.nc then for _,v in ipairs(c:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide=false end end end
	if cfg.grab then
		local hd=LP:FindFirstChild("IsHeld") if hd and hd.Value then if sEvt then sEvt:FireServer() end h.PlatformStand=false h.Sit=false r.Anchored=false r.AssemblyLinearVelocity=ZV r.AssemblyAngularVelocity=ZV end
		for _,v in ipairs(r:GetChildren()) do if v~=bv and v~=bg and (v:IsA("BodyPosition") or v:IsA("BodyGyro") or v:IsA("AlignPosition") or v:IsA("AlignOrientation")) then v:Destroy() end end
	end
	if cfg.burn then for _,v in ipairs(c:GetDescendants()) do if v:IsA("Fire") or v:IsA("Smoke") then v:Destroy() end end if h.Health<lHP and (lHP-h.Health)<20 then h.Health=lHP end end lHP=h.Health
	if cfg.fling then
		for _,pl in ipairs(P:GetPlayers()) do if pl~=LP and pl.Character then for _,pt in ipairs(pl.Character:GetDescendants()) do if pt:IsA("BasePart") then pt.CanCollide=false end end end end
		if not cfg.flyOn and not cfg.wsOn and cfg.tr=="none" then if r.AssemblyAngularVelocity.Magnitude>50 then r.AssemblyAngularVelocity=ZV end if r.AssemblyLinearVelocity.Magnitude>130 then r.AssemblyLinearVelocity=ZV end end
	end
	if cfg.void and r.Position.Y<-50 then r.AssemblyLinearVelocity=ZV r.CFrame=CFrame.new(0,50,0) end
	if cfg.flyOn and bv and bg then
		local cf,d=Cam.CFrame,ZV
		if UIS:IsKeyDown(119) then d=d+cf.LookVector end if UIS:IsKeyDown(115) then d=d-cf.LookVector end if UIS:IsKeyDown(97) then d=d-cf.RightVector end if UIS:IsKeyDown(100) then d=d+cf.RightVector end
		if UIS:IsKeyDown(32) then d=d+Vector3.new(0,1,0) end if UIS:IsKeyDown(304) then d=d-Vector3.new(0,1,0) end
		if d.Magnitude==0 and h.MoveDirection.Magnitude>0 then d=(cf.LookVector*-h.MoveDirection.Z)+(cf.RightVector*h.MoveDirection.X) if d.Magnitude==0 then d=h.MoveDirection end end bv.Velocity=d.Magnitude>0 and d.Unit*cfg.fs or ZV bg.CFrame=cf
	end
	if cfg.wsOn and not cfg.flyOn then h.WalkSpeed=cfg.ws if h.MoveDirection.Magnitude>0 then r.CFrame=r.CFrame+(h.MoveDirection*(cfg.ws-16)*dt) end end
	local gp=workspace:FindFirstChild("GrabParts")
	if gp then
		if cfg.sp then local ao=gp:FindFirstChild("DragPart") and gp.DragPart:FindFirstChild("AlignOrientation") if ao then ao.Enabled=false end local w=gp:FindFirstChild("GrabPart") and gp.GrabPart:FindFirstChild("WeldConstraint") if w and w.Part1 then w.Part1.AssemblyAngularVelocity=Vector3.new(0,60,0) end end
		if cfg.rb then for _,v in ipairs(gp:GetDescendants()) do if v:IsA("Beam") then v.Color=ColorSequence.new(Color3.fromHSV((tick()*0.5)%1,1,1)) end end end
	end
	if cfg.tr~="none" then
		local t=getT() local tr=t and t.Character and t.Character:FindFirstChild("HumanoidRootPart") local th=t and t.Character and t.Character:FindFirstChild("Head")
		if cfg.tr=="orbit" and tr then h.PlatformStand=true r.AssemblyLinearVelocity=ZV r.CFrame=CFrame.new(tr.Position+Vector3.new(math.cos(ang)*5,3,math.sin(ang)*5)):ToWorldSpace(CFrame.Angles(0,ang*2,0)):ToWorldSpace(CFrame.Angles(1.57,0,0))
		elseif cfg.tr=="sit" and th then h.Sit=true r.AssemblyLinearVelocity=ZV r.CFrame=th.CFrame:ToWorldSpace(CFrame.new(0,1.4,0))
		elseif cfg.tr=="stalk" and tr then h.PlatformStand=true r.AssemblyLinearVelocity=ZV r.CFrame=tr.CFrame:ToWorldSpace(CFrame.new(0,0,2.2))
		elseif cfg.tr=="block" and tr then h.PlatformStand=true r.AssemblyLinearVelocity=ZV r.CFrame=tr.CFrame:ToWorldSpace(CFrame.new(0,0,-2.5)):ToWorldSpace(CFrame.Angles(0,3.14,0))
		elseif cfg.tr=="bang" and tr then h.PlatformStand=true r.AssemblyLinearVelocity=ZV r.CFrame=tr.CFrame:ToWorldSpace(CFrame.new(0,0,1.6+math.sin(ang*1.5)*1.1))
		elseif cfg.tr=="fling" and tr then h.PlatformStand=true r.CFrame=tr.CFrame r.AssemblyAngularVelocity=Vector3.new(0,9999,0) r.AssemblyLinearVelocity=Vector3.new(0,5,0)
		elseif cfg.tr=="floor" then h.PlatformStand=true r.CFrame=CFrame.new(r.Position):ToWorldSpace(CFrame.Angles(0,select(2,r.CFrame:ToOrientation()),0)):ToWorldSpace(CFrame.Angles(1.57,0,0))
		elseif cfg.tr=="tornado" then r.CFrame=r.CFrame:ToWorldSpace(CFrame.Angles(0,0.78,0))
		elseif cfg.tr=="seizure" then h:ChangeState(0) r.AssemblyAngularVelocity=Vector3.new(math.random(-25,25),math.random(-25,25),math.random(-25,25))
		elseif cfg.tr=="fake" then tk=tk+dt if tk>0.25 then tk=0 r.Anchored=not r.Anchored end
		elseif cfg.tr=="tpall" then local pl=P:GetPlayers() local pk=pl[(math.floor(ang/15)%#pl)+1] if pk and pk~=LP and pk.Character and pk.Character:FindFirstChild("HumanoidRootPart") then r.CFrame=pk.Character.HumanoidRootPart.CFrame:ToWorldSpace(CFrame.new(0,3,0)) end end
	end
end)
