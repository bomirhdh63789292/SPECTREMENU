-- This file was generated at discord.gg/syncrypt

local game_ = game
local t1 = {
	value1 = game_.GetService(game_, "Players"),
	value2 = game:GetService("RunService"),
	value3 = game:GetService("UserInputService"),
	value4 = game:GetService("ReplicatedStorage")
}
local game_2 = game

t1.value5 = game_2.GetService(game_2, "CoreGui")
game:GetService("TweenService")
t1.value6 = t1.value1.LocalPlayer
t1.value7 = workspace.CurrentCamera

local value6 = t1.value6

t1.value8 = value6.WaitForChild(value6, "Backpack", 5)

function t1.value9(p1)
	local RemoteNovos = t1.value4:FindFirstChild("RemoteNovos")

	if RemoteNovos then
		RemoteNovos = RemoteNovos:FindFirstChild("mercadinmote")
	end

	if not RemoteNovos then
		return
	end

	pcall(function()
		RemoteNovos:FireServer("pluggg", { p1 })
	end)
end
function t1.value10(p2, p3, p4)
	local ScreenGui = Instance.new("ScreenGui", t1.value5)

	ScreenGui.Name = "NotifyGui"

	local Frame = Instance.new("Frame", ScreenGui)

	Frame.Size = UDim2.new(0, 200, 0, 80)
	Frame.Position = UDim2.new(0.5, -100, 0.1, 0)
	Frame.BackgroundColor3 = Color3.fromRGB(0, 50, 100)
	Frame.BorderSizePixel = 0
	Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 6)

	local TextLabel = Instance.new("TextLabel", Frame)

	TextLabel.Size = UDim2.new(1, 0, 0, 20)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Text = p2
	TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.TextSize = 14

	local TextLabel2 = Instance.new("TextLabel", Frame)

	TextLabel2.Size = UDim2.new(1, 0, 0, 60)
	TextLabel2.Position = UDim2.new(0, 0, 0, 20)
	TextLabel2.BackgroundTransparency = 1
	TextLabel2.Text = p3
	TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel2.Font = Enum.Font.Gotham
	TextLabel2.TextSize = 12
	TextLabel2.TextWrapped = true
	task.delay(p4, function()
		local Parent = ScreenGui

		if Parent then
			Parent = ScreenGui.Parent
		end

		if not Parent then
			return
		end

		ScreenGui:Destroy()
	end)
end

t1.value11 = {}
t1.value12 = false
t1.value13 = false
t1.value14 = 10
t1.value15 = 0.2
t1.value16 = false
t1.value17 = 100
t1.value18 = false
t1.value19 = false
t1.value20 = false
t1.value21 = false
t1.value22 = false
t1.value23 = false
t1.value24 = false
t1.value25 = false
t1.value26 = false
t1.value27 = nil
t1.value28 = false
t1.value29 = 10
t1.value30 = {
	"AK47",
	"Uzi",
	"PARAFAL",
	"Glock 17",
	"Faca",
	"IA2",
	"G3",
	"Dinamite",
	"Hi Power",
	"Natalina",
	"HK416",
	"M16A1",
	"M1911",
	"Lockpick",
	"Escudo",
	"Skate",
	"Saco de lixo",
	"Peça de Arma",
	"Tratamento",
	"AR-15",
	"PS5",
	"C4",
	"USP",
	"Xbox"
}
t1.value31 = {
	{
		Name = "Praca",
		CFrame = CFrame.new(-291.579559, 3.26299787, 342.192535)
	},
	{
		Name = "Gas",
		CFrame = CFrame.new(-469.959015, 3.25349784, -54.3936005)
	},
	{
		Name = "HP",
		CFrame = CFrame.new(-543.439941, 3.26299858, 645.16864)
	},
	{
		Name = "Tabacaria",
		CFrame = CFrame.new(-83.1141129, 13.1430578, 74.7073364)
	},
	{
		Name = "Garagem",
		CFrame = CFrame.new(-466.870148, 7.64567232, 350.242737)
	},
	{
		Name = "Concessionaria",
		CFrame = CFrame.new(-91.3902893, 8.07136822, 520.355347)
	},
	{
		Name = "Gari",
		CFrame = CFrame.new(-518.672852, 3.16749811, -1.16962147, 0, 0, -1, 0, 1, 0, 1, 0, 0)
	},
	{
		Name = "Imobiliaria",
		CFrame = CFrame.new(-284.904785, 8.26088619, -72.2896194, 0, 0, -1, 0, 1, 0, 1, 0, 0)
	},
	{
		Name = "PM",
		CFrame = CFrame.new(-980.181458, 2.27553082, 467.080536)
	},
	{
		Name = "PRF",
		CFrame = CFrame.new(6662.24512, 36.6637421, 5047.83838, 0.707134247, 0, 0.707079291, 0, 1, 0, -0.707079291, 0, 0.707134247)
	},
	{
		Name = "Mineracao",
		CFrame = CFrame.new(201.932144, 2.76136589, 145.50531, 0, 0, 1, 0, 1, 0, -1, 0, 0)
	},
	{
		Name = "Mecanica",
		CFrame = CFrame.new(-180.608261, 3.29813337, -532.4151, 0.422592998, 0, -0.906319618, 0, 1, 0, 0.906319618, 0, 0.422592998)
	},
	{
		Name = "Fazenda",
		CFrame = CFrame.new(817.243225, 3.26249814, -87.316864, 0, 0, 1, 0, 1, 0, -1, 0, 0)
	},
	{
		Name = "Prefeitura",
		CFrame = CFrame.new(-284.388458, 15.1148872, 88.0397873, 0, 0, -1, 0, 1, 0, 1, 0, 0)
	},
	{
		Name = "Banco",
		CFrame = CFrame.new(-27.2709007, 11.5685892, 418.200653)
	},
	{
		Name = "Ilegal",
		CFrame = CFrame.new(12045.0146, 37.3188896, 12826.2041, -0.257956624, 0.00115467981, -0.966156006, -0.0795417428, 0.99657917, 0.0224280898, 0.962876916, 0.0826351941, -0.256982446)
	},
	{
		Name = "Predio 1",
		CFrame = CFrame.new(-1595.23328, 204.074341, 555.895386, 0.939687431, -0.34203434, 1.8179417e-6, 1.8179417e-6, 0.000010251999, 1, -0.34203434, -0.93968749, 0.000010251999)
	},
	{
		Name = "Devs Mini City",
		CFrame = CFrame.new(2555.44263, 303.167755, -1004.13763, -0.422592998, 0, 0.906319618, 0, 1, 0, -0.906319618, 0, -0.422592998)
	}
}
t1.value32 = Instance.new("ScreenGui", t1.value5)
t1.value32.Name = "AimFOVGui"
t1.value32.Enabled = false

local Frame = Instance.new("Frame", t1.value32)

Frame.Size = UDim2.new(0, t1.value17 * 2, 0, t1.value17 * 2)
Frame.Position = UDim2.new(0.5, -t1.value17, 0.5, -t1.value17)
Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 255)
t1.value33 = nil
Frame.BackgroundTransparency = 0.8
Frame.BorderSizePixel = 0
Instance.new("UICorner", Frame).CornerRadius = UDim.new(1, 0)
t1.value34 = Instance.new("ScreenGui", t1.value5)
t1.value34.Name = "LockIndicator"
t1.value34.Enabled = false

local Frame2 = Instance.new("Frame", t1.value34)

Frame2.Size = UDim2.new(0, 50, 0, 50)
Frame2.Position = UDim2.new(0.5, -25, 0.5, -25)
Frame2.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
Frame2.BackgroundTransparency = 0.5
Frame2.BorderSizePixel = 0
Instance.new("UICorner", Frame2).CornerRadius = UDim.new(1, 0)
t1.value35 = nil
t1.value35 = nil

function t1.value36()
	if not t1.value35 then
		t1.value35 = coroutine.create(function()
			while t1.value35 do
				local Character = t1.value6.Character
				local Humanoid

				if Character then
					Humanoid = Character:FindFirstChildOfClass("Humanoid")
				else
					Humanoid = Character
				end

				if Humanoid and Character:FindFirstChildOfClass("Humanoid").Health <= t1.value29 then
					t1.value6:Kick("Vida atingiu o limite!")

					return
				end

				task.wait(0.1)
			end
		end)
		coroutine.resume(t1.value35)
		t1.value10("Auto-Kick Vida", "Ativado!", 2)

		return
	end

	if not t1.value35 then
		t1.value10("Auto-Kick Vida", "Desativado!", 2)

		return
	end

	coroutine.close(t1.value35)
	t1.value35 = nil
	t1.value10("Auto-Kick Vida", "Desativado!", 2)
end
function t1.value37()
	local RemoteNovos = t1.value4:FindFirstChild("RemoteNovos")

	if RemoteNovos then
		RemoteNovos = RemoteNovos:FindFirstChild("pergunta")
	end

	if not RemoteNovos then
		t1.value10("Lavar Dinheiro", "Remote \'pergunta\' nao encontrado!", 2)

		return
	end

	pcall(function()
		RemoteNovos:FireServer("LavagemFeita", nil, nil)
	end)
	t1.value10("Lavar Dinheiro Sujo", "Executado!", 2)
end

t1.value38 = nil

local cFrame = CFrame.new(11795.1787, 52.6716766, 12414.9424, 0.999990165, -0.00173844711, 0.00409965683, 0.00173136091, 0.999997139, 0.00173136091, -0.00410268363, -0.00172424584, 0.999990106)

t1.value39 = nil
t1.value40 = cFrame
t1.value41 = nil
t1.value42 = nil
t1.value43 = nil

function t1.value42()
	local Character = t1.value6.Character

	if Character then
		Character = Character:FindFirstChild("HumanoidRootPart")
	end

	if not Character then
		return
	end

	local RemoteNovos = t1.value4:FindFirstChild("RemoteNovos")

	if not RemoteNovos then
		return
	end

	local v19 = RemoteNovos.FindFirstChild(RemoteNovos, "trabalhos")
	local v20 = RemoteNovos.FindFirstChild(RemoteNovos, "MST")
	local BasesFac = workspace:FindFirstChild("BasesFac")

	if BasesFac then
		BasesFac = BasesFac:FindFirstChild("PCC")
	end

	if v20 and BasesFac then
		pcall(function()
			v20:InvokeServer("ocupacao", { BasesFac })
		end)
	end

	task.wait(0.5)
	Character.CFrame = t1.value40
	task.wait(0.6)

	local n1 = 0
	local lower = string.lower
	local v24 = nil
	local Tesoura = lower("Tesoura")

	local function v26(p5)
		if p5 then
			local GetChildren = p5.GetChildren

			for _, v in ipairs(GetChildren(p5)) do
				local isTool = v:IsA("Tool")

				if isTool then
					isTool = string.lower(v.Name) == v24
				end

				if isTool then
					n1 = n1 + 1
				else
					local isValueBase = v:IsA("ValueBase")

					if isValueBase then
						isValueBase = string.lower(v.Name) == v24
					end

					if isValueBase then
						local v32 = n1
						local Value = v.Value

						n1 = v32 + (tonumber(Value) or 1)
					end
				end
			end
		end
	end

	v24 = Tesoura
	v26(t1.value8)
	v26(t1.value6.Character)

	if n1 < 1 then
		t1.value9("Tesoura")
		task.wait(0.8)
	end

	local n2 = 0
	local lower2 = string.lower
	local v36 = nil
	local plantaSuja = lower2("Planta Suja")

	local function v38(p6)
		if p6 then
			local GetChildren = p6.GetChildren

			for _, v in ipairs(GetChildren(p6)) do
				local isTool = v:IsA("Tool")

				if isTool then
					isTool = string.lower(v.Name) == v36
				end

				if isTool then
					n2 = n2 + 1
				else
					local isValueBase = v:IsA("ValueBase")

					if isValueBase then
						isValueBase = string.lower(v.Name) == v36
					end

					if isValueBase then
						local v44 = n2
						local Value = v.Value

						n2 = v44 + (tonumber(Value) or 1)
					end
				end
			end
		end
	end

	v36 = plantaSuja
	v38(t1.value8)
	v38(t1.value6.Character)

	local v46 = n2

	if v46 >= 10 then
		if v19 then
			pcall(function()
				v19:FireServer("mesadadePreparor1")
			end)
		end

		task.wait(14)
	else
		t1.value10("Farm Planta", "Planta Suja insuficiente (" .. v46 .. "/10)", 2)
	end

	local n3 = 0
	local lower3 = string.lower
	local v49 = nil
	local plantaLimpa = lower3("Planta Limpa")

	local function v51(p7)
		if p7 then
			local GetChildren = p7.GetChildren

			for _, v in ipairs(GetChildren(p7)) do
				local isTool = v:IsA("Tool")

				if isTool then
					isTool = string.lower(v.Name) == v49
				end

				if isTool then
					n3 = n3 + 1
				else
					local isValueBase = v:IsA("ValueBase")

					if isValueBase then
						isValueBase = string.lower(v.Name) == v49
					end

					if isValueBase then
						local v57 = n3
						local Value = v.Value

						n3 = v57 + (tonumber(Value) or 1)
					end
				end
			end
		end
	end

	v49 = plantaLimpa
	v51(t1.value8)
	v51(t1.value6.Character)

	local v59 = n3
	local n4 = 0
	local lower4 = string.lower
	local v62 = nil
	local v63 = lower4("Plástico Vazio")

	local function v64(p8)
		if p8 then
			local GetChildren = p8.GetChildren

			for _, v in ipairs(GetChildren(p8)) do
				local isTool = v:IsA("Tool")

				if isTool then
					isTool = string.lower(v.Name) == v62
				end

				if isTool then
					n4 = n4 + 1
				else
					local isValueBase = v:IsA("ValueBase")

					if isValueBase then
						isValueBase = string.lower(v.Name) == v62
					end

					if isValueBase then
						local v70 = n4
						local Value = v.Value

						n4 = v70 + (tonumber(Value) or 1)
					end
				end
			end
		end
	end

	v62 = v63
	v64(t1.value8)
	v64(t1.value6.Character)

	if v59 > 0 then
		for _ = 1, v59 do
			t1.value9("Plástico Vazio")
		end

		task.wait(1)
	end

	local n5 = 0
	local lower5 = string.lower
	local v75 = nil
	local plantaLimpa2 = lower5("Planta Limpa")

	local function v77(p9)
		if p9 then
			local GetChildren = p9.GetChildren

			for _, v in ipairs(GetChildren(p9)) do
				local isTool = v:IsA("Tool")

				if isTool then
					isTool = string.lower(v.Name) == v75
				end

				if isTool then
					n5 = n5 + 1
				else
					local isValueBase = v:IsA("ValueBase")

					if isValueBase then
						isValueBase = string.lower(v.Name) == v75
					end

					if isValueBase then
						local v83 = n5
						local Value = v.Value

						n5 = v83 + (tonumber(Value) or 1)
					end
				end
			end
		end
	end

	v75 = plantaLimpa2
	v77(t1.value8)
	v77(t1.value6.Character)

	local v85 = n5
	local n6 = 0
	local lower6 = string.lower
	local v88 = nil
	local v89 = lower6("Plástico Vazio")

	local function v90(p10)
		if p10 then
			local GetChildren = p10.GetChildren

			for _, v in ipairs(GetChildren(p10)) do
				local isTool = v:IsA("Tool")

				if isTool then
					isTool = string.lower(v.Name) == v88
				end

				if isTool then
					n6 = n6 + 1
				else
					local isValueBase = v:IsA("ValueBase")

					if isValueBase then
						isValueBase = string.lower(v.Name) == v88
					end

					if isValueBase then
						local v96 = n6
						local Value = v.Value

						n6 = v96 + (tonumber(Value) or 1)
					end
				end
			end
		end
	end

	v88 = v89
	v90(t1.value8)
	v90(t1.value6.Character)

	local v98 = n6
	local v99 = math.min(v85, v98)
	local v100

	if v99 > 0 then
		v100 = v19
	else
		v100 = false
	end

	if v100 then
		for _ = 1, v99 do
			pcall(function()
				v19:FireServer("mesadadePreparor2")
			end)
			task.wait(0.2)
		end
	end

	local n7 = 0
	local lower7 = string.lower
	local v104 = nil
	local v105 = lower7("Plástico Pronto")

	local function v106(p11)
		if p11 then
			local GetChildren = p11.GetChildren

			for _, v in ipairs(GetChildren(p11)) do
				local isTool = v:IsA("Tool")

				if isTool then
					isTool = string.lower(v.Name) == v104
				end

				if isTool then
					n7 = n7 + 1
				else
					local isValueBase = v:IsA("ValueBase")

					if isValueBase then
						isValueBase = string.lower(v.Name) == v104
					end

					if isValueBase then
						local v112 = n7
						local Value = v.Value

						n7 = v112 + (tonumber(Value) or 1)
					end
				end
			end
		end
	end

	v104 = v105
	v106(t1.value8)
	v106(t1.value6.Character)

	local v114 = n7
	local v115

	if v114 > 0 then
		v115 = v19
	else
		v115 = false
	end

	if not v115 then
		return
	end

	local n8 = 1
	local v117 = n8 < 0
	local v118 = 1 - n8

	while true do
		v118 = n8 + v118

		local v119 = not v117

		if v119 then
			v119 = v118 <= v114
		end

		if not (v117 and v114 <= v118 and true or v119) then
			return
		end

		pcall(function()
			v19:FireServer("vailogobora")
		end)
		task.wait(0.2)
	end
end
function t1.value44()
	t1.value24 = not t1.value24

	if t1.value24 then
		t1.value38 = coroutine.create(function()
			while t1.value24 do
				pcall(t1.value42)
				task.wait(2)
			end
		end)
		coroutine.resume(t1.value38)
		t1.value10("Auto Farm Planta", "Ativado!", 2)

		return
	end

	if not t1.value38 then
		t1.value10("Auto Farm Planta", "Desativado!", 2)

		return
	end

	coroutine.close(t1.value38)
	t1.value10("Auto Farm Planta", "Desativado!", 2)
end

t1.value41 = nil
t1.value45 = nil

function t1.value46()
	t1.value20 = not t1.value20

	if t1.value20 then
		t1.value41 = coroutine.create(function()
			while t1.value20 do
				local function v120()
					local Character = t1.value6.Character
					local HumanoidRootPart

					if Character then
						HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
					else
						HumanoidRootPart = Character
					end

					if not HumanoidRootPart then
						return
					end

					Character.HumanoidRootPart.CFrame = t1.value31[7].CFrame

					local RemoteNovos = t1.value4:WaitForChild("RemoteNovos")

					RemoteNovos.WaitForChild(RemoteNovos, "bixobrabo"):FireServer("/trabalhar gari")

					local ipairs_ = ipairs
					local v125, v126, v127 = ipairs_(workspace:GetDescendants())
					local huge = math.huge
					local v129 = nil

					while true do
						local v130

						v127, v130 = v125(v126, v127)

						if not v127 then
							break
						end

						local v131 = v130.Name == "LEXOS"

						if v131 then
							v131 = v130.IsA(v130, "BasePart")

							if v131 then
								v131 = v130.CanCollide
							end
						end

						if v131 then
							ipairs_ = (Character.HumanoidRootPart.Position - v130.Position).Magnitude

							if ipairs_ < huge then
								huge = ipairs_
							else
								v130 = v129
							end
						else
							v130 = v129
						end

						v129 = v130
					end

					if not v129 then
						return
					end

					Character.HumanoidRootPart.CFrame = CFrame.new(v129.Position + Vector3.new(0, 3, 0))

					for _, child in ipairs(v129:GetChildren()) do
						if child:IsA("ProximityPrompt") then
							fireproximityprompt(child)

							return
						end
					end
				end

				pcall(v120)
				task.wait(0.3)
			end
		end)
		coroutine.resume(t1.value41)
		t1.value10("Auto-Colect Gari", "Ativado!", 2)

		return
	end

	if not t1.value41 then
		t1.value10("Auto-Colect Gari", "Desativado!", 2)

		return
	end

	coroutine.close(t1.value41)
	t1.value41 = nil
	t1.value10("Auto-Colect Gari", "Desativado!", 2)
end

t1.value47 = nil

function t1.value48()
	t1.value21 = not t1.value21

	if t1.value21 then
		t1.value47 = coroutine.create(function()
			while t1.value21 do
				local function v134()
					local Character = t1.value6.Character
					local HumanoidRootPart

					if Character then
						HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
					else
						HumanoidRootPart = Character
					end

					if not HumanoidRootPart then
						return
					end

					Character.HumanoidRootPart.CFrame = t1.value31[11].CFrame

					local RemoteNovos = t1.value4:WaitForChild("RemoteNovos")
					local v138 = RemoteNovos.WaitForChild(RemoteNovos, "bixobrabo")

					v138.FireServer(v138, "/trabalhar mineracao")

					local ipairs_ = ipairs
					local v140, v141, v142 = ipairs_(workspace:GetDescendants())
					local huge = math.huge
					local v144 = nil

					while true do
						local v145

						v142, v145 = v140(v141, v142)

						if not v142 then
							break
						end

						local v146 = v145.Name == "Rock"

						if v146 then
							v146 = v145:IsA("BasePart")

							if v146 then
								v146 = v145.CanCollide
							end
						end

						if v146 then
							ipairs_ = (Character.HumanoidRootPart.Position - v145.Position).Magnitude

							if ipairs_ < huge then
								huge = ipairs_
							else
								v145 = v144
							end
						else
							v145 = v144
						end

						v144 = v145
					end

					if not v144 then
						return
					end

					Character.HumanoidRootPart.CFrame = CFrame.new(v144.Position + Vector3.new(0, 3, 0))

					local GetChildren = v144.GetChildren

					for _, v in ipairs(GetChildren(v144)) do
						if v:IsA("ProximityPrompt") then
							fireproximityprompt(v)

							return
						end
					end
				end

				pcall(v134)
				task.wait(0.3)
			end
		end)
		coroutine.resume(t1.value47)
		t1.value10("Auto-Colect Minerador", "Ativado!", 2)

		return
	end

	if not t1.value47 then
		t1.value10("Auto-Colect Minerador", "Desativado!", 2)

		return
	end

	coroutine.close(t1.value47)
	t1.value10("Auto-Colect Minerador", "Desativado!", 2)
end

t1.value45 = nil

function t1.value49()
	t1.value22 = not t1.value22

	if t1.value22 then
		t1.value45 = coroutine.create(function()
			while t1.value22 do
				pcall(function()
					local Character = t1.value6.Character
					local HumanoidRootPart

					if Character then
						HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
					else
						HumanoidRootPart = Character
					end

					if not HumanoidRootPart then
						return
					end

					Character.HumanoidRootPart.CFrame = t1.value31[13].CFrame
					t1.value4:WaitForChild("RemoteNovos"):WaitForChild("bixobrabo"):FireServer("/trabalhar fazenda")

					local v152, v153, v154 = ipairs(workspace:GetDescendants())
					local huge = math.huge
					local v156 = nil

					while true do
						local v157

						v154, v157 = v152(v153, v154)

						if not v154 then
							break
						end

						local isModel = v157.Name == "Planta" and v157:IsA("Model")

						if isModel then
							isModel = v157:FindFirstChild("Root")
						end

						local Magnitude

						if isModel then
							Magnitude = (Character.HumanoidRootPart.Position - v157.Root.Position).Magnitude

							if Magnitude >= huge then
								v157 = v156
								Magnitude = huge
							end
						else
							v157 = v156
							Magnitude = huge
						end

						v156 = v157
						huge = Magnitude
					end

					local Root

					if v156 then
						Root = v156.Root
					else
						Root = v156
					end

					if not Root then
						return
					end

					Character.HumanoidRootPart.CFrame = CFrame.new(v156.Root.Position + Vector3.new(0, 3, 0))

					local ProximityPrompt = v156.Root:FindFirstChild("ProximityPrompt")

					if not ProximityPrompt then
						return
					end

					fireproximityprompt(ProximityPrompt)
				end)
				task.wait(0.6)
			end
		end)
		coroutine.resume(t1.value45)
		t1.value10("Auto Farm Fazenda", "Ativado!", 2)

		return
	end

	if not t1.value45 then
		t1.value10("Auto Farm Fazenda", "Desativado!", 2)

		return
	end

	coroutine.close(t1.value45)
	t1.value45 = nil
	t1.value10("Auto Farm Fazenda", "Desativado!", 2)
end

t1.value43 = nil

function t1.value50()
	t1.value23 = not t1.value23

	if t1.value23 then
		if not t1.value27 then
			t1.value10("Erro", "Salve uma posicao primeiro!", 2)
			t1.value23 = false

			return
		end

		t1.value43 = coroutine.create(function()
			while true do
				local value23 = t1.value23

				if value23 then
					value23 = t1.value27
				end

				if not value23 then
					return
				end

				local function v163()
					local Character = t1.value6.Character
					local HumanoidRootPart

					if Character then
						HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
					else
						HumanoidRootPart = Character
					end

					if not HumanoidRootPart then
						return
					end

					local MapaGeral = workspace:FindFirstChild("MapaGeral")

					if MapaGeral then
						MapaGeral = workspace.MapaGeral:FindFirstChild("FavelaV2")

						if MapaGeral then
							MapaGeral = workspace.MapaGeral.FavelaV2:FindFirstChild("objetosMissao")
						end
					end

					Character.HumanoidRootPart.CFrame = t1.value27
					t1.value4:WaitForChild("RemoteNovos"):WaitForChild("trabalhos"):FireServer("missaoPECAS")

					if not MapaGeral then
						return
					end

					for _, descendant in ipairs(MapaGeral:GetDescendants()) do
						if descendant:IsA("ProximityPrompt") then
							descendant.HoldDuration = 0
							fireproximityprompt(descendant)
						end
					end
				end

				pcall(v163)
				task.wait(0.2)
			end
		end)
		coroutine.resume(t1.value43)
		t1.value10("Auto Farm Pecas", "Ativado!", 2)

		return
	end

	if not t1.value43 then
		t1.value10("Auto Farm Pecas", "Desativado!", 2)

		return
	end

	coroutine.close(t1.value43)
	t1.value43 = nil
	t1.value10("Auto Farm Pecas", "Desativado!", 2)
end

t1.value39 = nil

function t1.value51()
	t1.value25 = not t1.value25

	if t1.value25 then
		t1.value39 = coroutine.create(function()
			while t1.value25 do
				pcall(function()
					local Character = t1.value6.Character
					local HumanoidRootPart

					if Character then
						HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
					else
						HumanoidRootPart = Character
					end

					if not HumanoidRootPart then
						return
					end

					local huge = math.huge
					local v172 = nil

					for _, descendant in ipairs(workspace:GetDescendants()) do
						local Parent = descendant:IsA("ProximityPrompt") and descendant.Parent

						if Parent then
							Parent = descendant.Parent:IsA("BasePart")
						end

						if Parent then
							local Magnitude = (Character.HumanoidRootPart.Position - descendant.Parent.Position).Magnitude
							local v177

							if Magnitude <= descendant.MaxActivationDistance then
								v177 = Magnitude < huge
							else
								v177 = false
							end

							if v177 then
								v172 = descendant
								huge = Magnitude
							end
						end
					end

					if not v172 then
						return
					end

					fireproximityprompt(v172)
				end)
				task.wait(0.1)
			end
		end)
		coroutine.resume(t1.value39)
		t1.value10("Auto Click", "Ativado!", 2)

		return
	end

	if not t1.value39 then
		t1.value10("Auto Click", "Desativado!", 2)

		return
	end

	coroutine.close(t1.value39)
	t1.value39 = nil
	t1.value10("Auto Click", "Desativado!", 2)
end

t1.value33 = nil

function t1.value52()
	t1.value26 = not t1.value26

	if t1.value26 then
		for _, descendant in ipairs(workspace:GetDescendants()) do
			if descendant:IsA("ProximityPrompt") then
				descendant.HoldDuration = 0
			end
		end

		t1.value33 = workspace.DescendantAdded:Connect(function(descendant)
			if not descendant:IsA("ProximityPrompt") then
				return
			end

			descendant.HoldDuration = 0
		end)
		t1.value10("Injetar Farms", "Farms injetados!", 2)

		return
	end

	if not t1.value33 then
		t1.value10("Injetar Farms", "Desativado!", 2)

		return
	end

	t1.value33:Disconnect()
	t1.value33 = nil
	t1.value10("Injetar Farms", "Desativado!", 2)
end
function t1.value53(p12)
	local Character = p12.Character

	if not Character then
		return
	end

	local Head = Character:FindFirstChild("Head")

	if not Head then
		return
	end

	Head.Size = Vector3.new(2, 1, 1)
	Head.Transparency = 0
	Head.Color = Color3.fromRGB(230, 180, 130)
	Head.Material = Enum.Material.SmoothPlastic
	Head.CanCollide = true
	Head.CanQuery = true
	Head.CanTouch = false
	Head.Massless = false
end
function t1.value54(p13)
	if p13 == t1.value6 then
		return
	end

	local Character = p13.Character

	if not Character then
		return
	end

	local Head = Character:FindFirstChild("Head")

	if not (Head and Character:FindFirstChildOfClass("Humanoid")) then
		return
	end

	Head.Size = Vector3.new(t1.value14, t1.value14, t1.value14)
	Head.Transparency = t1.value15
	Head.Color = Color3.fromRGB(0, 255, 100)
	Head.Material = Enum.Material.Neon
	Head.CanCollide = false
	Head.CanQuery = true
	Head.CanTouch = true
	Head.Massless = true

	for _, child in pairs(Head:GetChildren()) do
		if child:IsA("SpecialMesh") or (child:IsA("BlockMesh") or child:IsA("Decal")) then
			child:Destroy()
		end
	end
end
function t1.value55()
	t1.value13 = not t1.value13

	if t1.value13 then
		for _, player in ipairs(t1.value1:GetPlayers()) do
			t1.value54(player)
		end

		t1.value10("Hitbox", "Ativado!", 2)
	else
		for _, player in ipairs(t1.value1:GetPlayers()) do
			t1.value53(player)
		end

		t1.value10("Hitbox", "Desativado!", 2)
	end
end

t1.value2.RenderStepped:Connect(function()
	if t1.value13 then
		local ipairs_ = ipairs
		local value1 = t1.value1

		for _, player in ipairs_(value1.GetPlayers(value1)) do
			if player ~= t1.value6 then
				t1.value54(player)
			end
		end
	end
end)
t1.value1.PlayerRemoving:Connect(function(player)
	if player == t1.value6 then
		return
	end

	t1.value53(player)
end)
t1.value1.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function()
		if t1.value13 then
			return
		end

		t1.value53(player)
	end)
end)
t1.value2.Stepped:Connect(function()
	local Character = t1.value19 and t1.value6.Character

	if not Character then
		return
	end

	local GetChildren = Character.GetChildren

	for _, v in pairs(GetChildren(Character)) do
		if v:IsA("BasePart") then
			v.CanCollide = false
		end
	end
end)
t1.value2.Heartbeat:Connect(function()
	local Character = t1.value6.Character
	local DanoQueda = Character and Character:FindFirstChild("DanoQueda")

	if not DanoQueda then
		return
	end

	DanoQueda:Destroy()
end)
t1.value56 = false
t1.value3.InputBegan:Connect(function(input)
	if input.UserInputType ~= Enum.UserInputType.MouseButton2 then
		return
	end

	t1.value56 = true
end)
t1.value3.InputEnded:Connect(function(input)
	if input.UserInputType ~= Enum.UserInputType.MouseButton2 then
		return
	end

	t1.value56 = false
end)
t1.value2.RenderStepped:Connect(function()
	local value16 = t1.value16
	local value17, mouseLocation, v203, v204, v205, v206, v207, Character, v209, v210, Magnitude

	if not value16 then
		if value16 then
			value17 = t1.value17
			mouseLocation = t1.value3:GetMouseLocation()
			t1.value32.Enabled = true
			v203, v204, v205 = pairs(t1.value1:GetPlayers())
			v206 = nil

			while true do
				v205, v207 = v203(v204, v205)

				if not v205 then
					break
				end

				Character = v207 ~= t1.value6 and v207.Character

				if Character then
					Character = v207.Character:FindFirstChild("Head")
				end

				if Character then
					v209, v210 = t1.value7:WorldToViewportPoint(v207.Character.Head.Position)

					if v210 then
						Magnitude = (Vector2.new(v209.X, v209.Y) - mouseLocation).Magnitude

						if Magnitude >= value17 then
							v207 = v206
							Magnitude = value17
						end
					else
						v207 = v206
						Magnitude = value17
					end
				else
					v207 = v206
					Magnitude = value17
				end

				v206 = v207
				value17 = Magnitude
			end

			if v206 then
				t1.value7.CFrame = CFrame.new(t1.value7.CFrame.Position, v206.Character.Head.Position)
				t1.value34.Enabled = true

				return
			else
				t1.value34.Enabled = false

				return
			end
		else
			t1.value32.Enabled = false
			t1.value34.Enabled = false
		end

		return
	end

	value16 = t1.value56

	if value16 then
		value17 = t1.value17
		mouseLocation = t1.value3:GetMouseLocation()
		t1.value32.Enabled = true
		v203, v204, v205 = pairs(t1.value1:GetPlayers())
		v206 = nil

		while true do
			v205, v207 = v203(v204, v205)

			if not v205 then
				break
			end

			Character = v207 ~= t1.value6 and v207.Character

			if Character then
				Character = v207.Character:FindFirstChild("Head")
			end

			if Character then
				v209, v210 = t1.value7:WorldToViewportPoint(v207.Character.Head.Position)

				if v210 then
					Magnitude = (Vector2.new(v209.X, v209.Y) - mouseLocation).Magnitude

					if Magnitude >= value17 then
						v207 = v206
						Magnitude = value17
					end
				else
					v207 = v206
					Magnitude = value17
				end
			else
				v207 = v206
				Magnitude = value17
			end

			v206 = v207
			value17 = Magnitude
		end

		if v206 then
			t1.value7.CFrame = CFrame.new(t1.value7.CFrame.Position, v206.Character.Head.Position)
			t1.value34.Enabled = true

			return
		else
			t1.value34.Enabled = false

			return
		end
	else
		t1.value32.Enabled = false
		t1.value34.Enabled = false
	end
end)
t1.value57 = _G or {}
t1.value57.AimAssistState = {
	assistEnabled = false,
	fovSize = 100,
	maxDistance = 100,
	stickStrength = 0.8,
	screenGui = nil,
	fovCircle = nil,
	targetMarker = nil,
	suggestionMarker = nil,
	renderConn = nil
}
t1.value58 = nil

local value57 = t1.value57

t1.value59 = nil
t1.value60 = nil
value57.TeamCheckState = {
	Enabled = true
}

function t1.value61()
	local AimAssistState = t1.value57.AimAssistState
	local screenGui = AimAssistState.screenGui
	local fovCircle, uDim2New, v217, v218, v219, UIStroke

	if not screenGui then
		if not screenGui then
			AimAssistState.screenGui = Instance.new("ScreenGui")
			AimAssistState.screenGui.Name = "AimAssistGui"
			AimAssistState.screenGui.ResetOnSpawn = false
			AimAssistState.screenGui.Parent = t1.value6:WaitForChild("PlayerGui")
			AimAssistState.fovCircle = Instance.new("Frame")
			AimAssistState.fovCircle.Name = "FOVCircle"
			AimAssistState.fovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
			AimAssistState.fovCircle.Position = UDim2.new(0.5, 0, 0.5, 0)
			AimAssistState.fovCircle.BackgroundTransparency = 1
			fovCircle = AimAssistState.fovCircle
			uDim2New = UDim2.new
			v217 = AimAssistState.fovSize * 2
			v218 = math.clamp(v217, 4, 10000)
			v219 = AimAssistState.fovSize * 2
			fovCircle.Size = uDim2New(0, v218, 0, (math.clamp(v219, 4, 10000)))
			AimAssistState.fovCircle.Visible = false
			AimAssistState.fovCircle.Parent = AimAssistState.screenGui
			UIStroke = Instance.new("UIStroke", AimAssistState.fovCircle)
			UIStroke.Thickness = 2
			UIStroke.Transparency = 0.2
			UIStroke.LineJoinMode = Enum.LineJoinMode.Round
			Instance.new("UICorner", AimAssistState.fovCircle).CornerRadius = UDim.new(1, 0)
			AimAssistState.targetMarker = Instance.new("Frame")
			AimAssistState.targetMarker.Name = "TargetMarker"
			AimAssistState.targetMarker.Size = UDim2.new(0, 10, 0, 10)
			AimAssistState.targetMarker.AnchorPoint = Vector2.new(0.5, 0.5)
			AimAssistState.targetMarker.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
			AimAssistState.targetMarker.BackgroundTransparency = 0.2
			AimAssistState.targetMarker.BorderSizePixel = 0
			AimAssistState.targetMarker.Visible = false
			AimAssistState.targetMarker.Parent = AimAssistState.screenGui
			Instance.new("UICorner", AimAssistState.targetMarker).CornerRadius = UDim.new(1, 0)
			AimAssistState.suggestionMarker = Instance.new("Frame")
			AimAssistState.suggestionMarker.Name = "SuggestionMarker"
			AimAssistState.suggestionMarker.Size = UDim2.new(0, 14, 0, 14)
			AimAssistState.suggestionMarker.AnchorPoint = Vector2.new(0.5, 0.5)
			AimAssistState.suggestionMarker.Position = UDim2.new(0.5, 0, 0.5, 0)
			AimAssistState.suggestionMarker.BackgroundColor3 = Color3.fromRGB(0, 255, 255)
			AimAssistState.suggestionMarker.BackgroundTransparency = 0.1
			AimAssistState.suggestionMarker.BorderSizePixel = 0
			AimAssistState.suggestionMarker.Visible = false
			AimAssistState.suggestionMarker.Parent = AimAssistState.screenGui
			Instance.new("UICorner", AimAssistState.suggestionMarker).CornerRadius = UDim.new(1, 0)
		end

		return
	end

	screenGui = AimAssistState.screenGui.Parent

	if not screenGui then
		AimAssistState.screenGui = Instance.new("ScreenGui")
		AimAssistState.screenGui.Name = "AimAssistGui"
		AimAssistState.screenGui.ResetOnSpawn = false
		AimAssistState.screenGui.Parent = t1.value6:WaitForChild("PlayerGui")
		AimAssistState.fovCircle = Instance.new("Frame")
		AimAssistState.fovCircle.Name = "FOVCircle"
		AimAssistState.fovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
		AimAssistState.fovCircle.Position = UDim2.new(0.5, 0, 0.5, 0)
		AimAssistState.fovCircle.BackgroundTransparency = 1
		fovCircle = AimAssistState.fovCircle
		uDim2New = UDim2.new
		v217 = AimAssistState.fovSize * 2
		v218 = math.clamp(v217, 4, 10000)
		v219 = AimAssistState.fovSize * 2
		fovCircle.Size = uDim2New(0, v218, 0, (math.clamp(v219, 4, 10000)))
		AimAssistState.fovCircle.Visible = false
		AimAssistState.fovCircle.Parent = AimAssistState.screenGui
		UIStroke = Instance.new("UIStroke", AimAssistState.fovCircle)
		UIStroke.Thickness = 2
		UIStroke.Transparency = 0.2
		UIStroke.LineJoinMode = Enum.LineJoinMode.Round
		Instance.new("UICorner", AimAssistState.fovCircle).CornerRadius = UDim.new(1, 0)
		AimAssistState.targetMarker = Instance.new("Frame")
		AimAssistState.targetMarker.Name = "TargetMarker"
		AimAssistState.targetMarker.Size = UDim2.new(0, 10, 0, 10)
		AimAssistState.targetMarker.AnchorPoint = Vector2.new(0.5, 0.5)
		AimAssistState.targetMarker.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
		AimAssistState.targetMarker.BackgroundTransparency = 0.2
		AimAssistState.targetMarker.BorderSizePixel = 0
		AimAssistState.targetMarker.Visible = false
		AimAssistState.targetMarker.Parent = AimAssistState.screenGui
		Instance.new("UICorner", AimAssistState.targetMarker).CornerRadius = UDim.new(1, 0)
		AimAssistState.suggestionMarker = Instance.new("Frame")
		AimAssistState.suggestionMarker.Name = "SuggestionMarker"
		AimAssistState.suggestionMarker.Size = UDim2.new(0, 14, 0, 14)
		AimAssistState.suggestionMarker.AnchorPoint = Vector2.new(0.5, 0.5)
		AimAssistState.suggestionMarker.Position = UDim2.new(0.5, 0, 0.5, 0)
		AimAssistState.suggestionMarker.BackgroundColor3 = Color3.fromRGB(0, 255, 255)
		AimAssistState.suggestionMarker.BackgroundTransparency = 0.1
		AimAssistState.suggestionMarker.BorderSizePixel = 0
		AimAssistState.suggestionMarker.Visible = false
		AimAssistState.suggestionMarker.Parent = AimAssistState.screenGui
		Instance.new("UICorner", AimAssistState.suggestionMarker).CornerRadius = UDim.new(1, 0)
	end
end

t1.value62 = nil

function t1.value63(p14, p15)
	local vector2 = Vector2.new(t1.value7.ViewportSize.X / 2, t1.value7.ViewportSize.Y / 2)
	local pairs_ = pairs
	local value1 = t1.value1
	local huge = math.huge
	local v225 = nil

	for _, player in pairs_(value1.GetPlayers(value1)) do
		local v228 = player ~= t1.value6

		if v228 then
			local value62 = t1.value6
			local v230

			if t1.value57.TeamCheckState and t1.value57.TeamCheckState.Enabled then
				local Team = player.Team

				if Team then
					Team = value62.Team
				end

				if Team then
					v230 = player.Team == value62.Team
				else
					v230 = false
				end
			else
				v230 = false
			end

			v228 = not v230

			if v228 then
				v228 = player.Character

				if v228 then
					v228 = player.Character:FindFirstChild("Humanoid")

					if v228 then
						if player.Character.Humanoid.Health > 0 then
							v228 = player.Character:FindFirstChild("Head")
						else
							v228 = false
						end
					end
				end
			end
		end

		if v228 then
			local Head = player.Character.Head
			local Magnitude = (Head.Position - t1.value7.CFrame.Position).Magnitude

			if Magnitude <= p15 then
				pairs_ = t1.value7

				local v234, v235 = pairs_:WorldToViewportPoint(Head.Position)

				if v235 then
					local vector22 = Vector2.new(v234.X, v234.Y)

					pairs_ = (vector22 - vector2).Magnitude

					local v237

					if pairs_ <= p14 then
						v237 = pairs_ < huge
					else
						v237 = false
					end

					if v237 then
						v225 = {
							player = player,
							screenPos = vector22,
							worldPos = Head.Position,
							worldDist = Magnitude,
							headPart = Head
						}
						huge = pairs_
					end
				end
			else
				pairs_ = Magnitude
			end
		end
	end

	return v225
end
function t1.value64(p16)
	if p16 and p16.headPart then
		local cFrame2 = CFrame.new(t1.value7.CFrame.Position, p16.headPart.Position)

		t1.value7.CFrame = t1.value7.CFrame:Lerp(cFrame2, t1.value57.AimAssistState.stickStrength)
	end
end

t1.value65 = nil

function t1.value66()
	local AimAssistState = t1.value57.AimAssistState

	if AimAssistState.renderConn then
		return
	end

	AimAssistState.renderConn = t1.value2.RenderStepped:Connect(function()
		if AimAssistState.assistEnabled and AimAssistState.screenGui then
			if AimAssistState.fovCircle then
				local fovSize = AimAssistState.fovSize
				local v241 = math.floor(fovSize)
				local v242 = math.clamp(v241, 2, 5000)
				local fovCircle = AimAssistState.fovCircle
				local uDim2New = UDim2.new
				local v245 = v242 * 2

				fovCircle.Size = uDim2New(0, v242 * 2, 0, v245)
				AimAssistState.fovCircle.Visible = true
			end

			local v246 = t1.value63(AimAssistState.fovSize, AimAssistState.maxDistance)

			if v246 then
				t1.value64(v246)

				local v247, v248, v249, suggestionMarker, uDim2New, v252

				if AimAssistState.targetMarker then
				elseif AimAssistState.suggestionMarker then
					AimAssistState.suggestionMarker.Visible = true
					AimAssistState.suggestionMarker.Position = UDim2.new(0.5, 0, 0.5, 0)
					AimAssistState.suggestionMarker.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
					v247 = tick() * 10
					v248 = AimAssistState
					v249 = 0.3 + 0.7 * math.sin(v247)
					suggestionMarker = v248.suggestionMarker
					uDim2New = UDim2.new
					v252 = 12 + 8 * v249
					suggestionMarker.Size = uDim2New(0, 12 + 8 * v249, 0, v252)
					AimAssistState.suggestionMarker.BackgroundTransparency = 0.1 + v249 * 0.3

					return
				else
					return
				end

				AimAssistState.targetMarker.Visible = true
				AimAssistState.targetMarker.Position = UDim2.new(0, v246.screenPos.X, 0, v246.screenPos.Y)

				local v253 = v246.worldDist / AimAssistState.maxDistance
				local v254 = math.clamp(v253, 0, 1)

				AimAssistState.targetMarker.BackgroundTransparency = 0.2 + v254 * 0.6

				local v255 = tick() * 8
				local v256 = math.sin(v255) * 0.5 + 0.5

				AimAssistState.targetMarker.Size = UDim2.new(0, 8 + 4 * v256, 0, 8 + 4 * v256)

				if AimAssistState.suggestionMarker then
					AimAssistState.suggestionMarker.Visible = true
					AimAssistState.suggestionMarker.Position = UDim2.new(0.5, 0, 0.5, 0)
					AimAssistState.suggestionMarker.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
					v247 = tick() * 10
					v248 = AimAssistState
					v249 = 0.3 + 0.7 * math.sin(v247)
					suggestionMarker = v248.suggestionMarker
					uDim2New = UDim2.new
					v252 = 12 + 8 * v249
					suggestionMarker.Size = uDim2New(0, 12 + 8 * v249, 0, v252)
					AimAssistState.suggestionMarker.BackgroundTransparency = 0.1 + v249 * 0.3

					return
				else
					return
				end
			else
				if AimAssistState.targetMarker then
					AimAssistState.targetMarker.Visible = false
					AimAssistState.targetMarker.Size = UDim2.new(0, 10, 0, 10)
				end

				if not AimAssistState.suggestionMarker then
					return
				end

				AimAssistState.suggestionMarker.Visible = false
				AimAssistState.suggestionMarker.BackgroundColor3 = Color3.fromRGB(0, 255, 255)
				AimAssistState.suggestionMarker.Size = UDim2.new(0, 14, 0, 14)

				return
			end
		else
			if AimAssistState.fovCircle then
				AimAssistState.fovCircle.Visible = false
			end

			if AimAssistState.targetMarker then
				AimAssistState.targetMarker.Visible = false
			end

			if not AimAssistState.suggestionMarker then
				return
			end

			AimAssistState.suggestionMarker.Visible = false
		end
	end)
end

t1.value67 = nil

function t1.value67()
	local AimAssistState = t1.value57.AimAssistState

	if not AimAssistState.renderConn then
		return
	end

	AimAssistState.renderConn:Disconnect()
	AimAssistState.renderConn = nil
end
function t1.value68()
	local AimAssistState = t1.value57.AimAssistState

	AimAssistState.assistEnabled = not AimAssistState.assistEnabled

	local _ = AimAssistState.assistEnabled

	if AimAssistState.assistEnabled then
		t1.value61()
		t1.value66()
		t1.value10("Aimbot Mobile (VMaster)", "Ativado!", 2)

		return
	end

	t1.value67()

	if AimAssistState.fovCircle then
		AimAssistState.fovCircle.Visible = false
	end

	if AimAssistState.targetMarker then
		AimAssistState.targetMarker.Visible = false
	end

	if not AimAssistState.suggestionMarker then
		t1.value10("Aimbot Mobile (VMaster)", "Desativado!", 2)

		return
	end

	AimAssistState.suggestionMarker.Visible = false
	t1.value10("Aimbot Mobile (VMaster)", "Desativado!", 2)
end

t1.value62 = false
t1.value60 = nil
t1.value69 = nil

function t1.value70()
	t1.value62 = not t1.value62

	if t1.value62 then
		t1.value60 = coroutine.create(function()
			while t1.value62 do
				local pairs_ = pairs
				local PlayerGui = t1.value6.PlayerGui
				local v262, v263, v264 = pairs_(PlayerGui.GetChildren(PlayerGui))

				while true do
					local v265

					v264, v265 = v262(v263, v264)

					if not v264 then
						break
					end

					local isScreenGui

					if v265.Name == "NotifyGui" then
						isScreenGui = v265:IsA("ScreenGui")
					else
						isScreenGui = false
					end

					if isScreenGui then
						v265:Destroy()
					end
				end

				for i, v in ipairs(t1.value30) do
					local function v269()
						local function v270()
							local v271 = i

							t1.value4:WaitForChild("Modules"):WaitForChild("InvRemotes"):WaitForChild("InvRequest"):InvokeServer("mudaInv", tostring(v271), v, "1")
						end

						pcall(v270)
					end

					task.spawn(v269)
				end

				task.wait(0.1)
			end
		end)
		coroutine.resume(t1.value60)
		t1.value10("Auto Roubar", "Ativado!", 2)

		return
	end

	if not t1.value60 then
		t1.value10("Auto Roubar", "Desativado!", 2)

		return
	end

	coroutine.close(t1.value60)
	t1.value60 = nil
	t1.value10("Auto Roubar", "Desativado!", 2)
end

t1.value59 = false
t1.value69 = {}
t1.value58 = nil

function t1.value71()
	if t1.value59 then
		return
	end

	t1.value59 = true
	t1.value69 = {}
	t1.value58 = coroutine.create(function()
		while t1.value59 do
			local Character = t1.value6.Character
			local HumanoidRootPart

			if Character then
				HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
			else
				HumanoidRootPart = Character
			end

			if HumanoidRootPart then
				local Position = Character.HumanoidRootPart.Position
				local pairs_ = pairs
				local value1 = t1.value1

				for _, player in pairs_(value1.GetPlayers(value1)) do
					local v279

					if player == t1.value6 then
						v279 = false
					else
						v279 = player.Character
					end

					if v279 then
						local Humanoid = player.Character:FindFirstChildOfClass("Humanoid")

						if Humanoid then
							if Humanoid.Health <= 0 then
								Humanoid = player.Character:FindFirstChild("HumanoidRootPart")
							else
								Humanoid = false
							end
						end

						if Humanoid then
							if (Position - player.Character.HumanoidRootPart.Position).Magnitude <= 10 then
								if not t1.value69[player] then
									t1.value69[player] = true

									local RemoteNovos = t1.value4:FindFirstChild("RemoteNovos")

									if RemoteNovos then
										RemoteNovos = t1.value4.RemoteNovos:FindFirstChild("bixobrabo")
									end

									if RemoteNovos then
										pcall(function()
											RemoteNovos:FireServer("/revistar morto")
										end)
									end

									local ipairs_ = ipairs
									local Character2 = player.Character

									for _, descendant in ipairs_(Character2.GetDescendants(Character2)) do
										local isProximityPrompt = descendant:IsA("ProximityPrompt")

										if isProximityPrompt then
											isProximityPrompt = descendant.Enabled
										end

										if isProximityPrompt then
											pcall(function()
												fireproximityprompt(descendant)
											end)
										end
									end
								end
							else
								t1.value69[player] = nil
							end
						end
					end
				end
			end

			task.wait(0.5)
		end
	end)
	coroutine.resume(t1.value58)
	t1.value10("Revistar Automatico", "Ativado!", 2)
end
function t1.value72()
	t1.value59 = false
	t1.value69 = {}

	if not t1.value58 then
		t1.value10("Revistar Automatico", "Desativado!", 2)

		return
	end

	coroutine.close(t1.value58)
	t1.value58 = nil
	t1.value10("Revistar Automatico", "Desativado!", 2)
end
function t1.value73()
	if t1.value59 then
		t1.value72()
	else
		t1.value71()
	end
end

t1.value74 = false
t1.value75 = nil
t1.value76 = {
	"Ant-Staff, Entrou um cara ai, melhor sair kkk",
	"Ant-Staff, Haha, o staff chegou! Tô fora!",
	"Ant-Staff, Alguém importante entrou, vou vazar!",
	"Ant-Staff, Deu ruim! Melhor dar no pé!",
	"Ant-Staff, O chefe chegou! Vazando rapidinho!",
	"Ant-Staff, Flw kkkkk",
	"Ant-Staff, Tem gente grande aqui! Vou sair!",
	"Ant-Staff, Melhor sair antes que me vejam!"
}

function t1.value77()
	t1.value6:Kick(t1.value76[math.random(1, #t1.value76)])
end
function t1.value78(p17)
	local v287 = p17 ~= t1.value6

	if not v287 then
		return v287 and true or false
	end

	v287 = p17.Team

	if not v287 then
		return v287 and true or false
	end

	v287 = p17.Team.Name == "STAFF"

	return v287 and true or false
end
function t1.value79()
	local ipairs_ = ipairs
	local value1 = t1.value1

	for _, player in ipairs_(value1.GetPlayers(value1)) do
		if t1.value78(player) then
			t1.value77()

			return
		end
	end

	t1.value75 = t1.value1.PlayerAdded:Connect(function(player)
		task.wait(1)

		if not t1.value74 then
			return
		end

		if t1.value78(player) then
			t1.value77()
		end

		player.Changed:Connect(function(p18)
			if not t1.value74 then
				return
			end

			local v292

			if p18 == "Team" then
				v292 = t1.value78(player)
			else
				v292 = false
			end

			if not v292 then
				return
			end

			t1.value77()
		end)
	end)

	for _, player in ipairs(t1.value1:GetPlayers()) do
		if player ~= t1.value6 then
			player.Changed:Connect(function(p19)
				if not t1.value74 then
					return
				end

				local v295

				if p19 == "Team" then
					v295 = t1.value78(player)
				else
					v295 = false
				end

				if not v295 then
					return
				end

				t1.value77()
			end)
		end
	end
end

t1.value80 = nil

function t1.value81()
	t1.value74 = not t1.value74

	if t1.value74 then
		t1.value79()
		t1.value10("Anti-Staff", "Ativado! Monitorando Team STAFF...", 2)

		return
	end

	if not t1.value75 then
		t1.value10("Anti-Staff", "Desativado!", 2)

		return
	end

	t1.value75:Disconnect()
	t1.value10("Anti-Staff", "Desativado!", 2)
end

t1.value82 = nil
t1.value83 = nil
t1.value84 = nil
t1.value85 = nil
t1.value86 = nil
t1.value87 = nil
t1.value88 = nil
t1.value89 = nil
t1.value90 = nil
t1.value91 = nil

function t1.value91()
	if not t1.value83 then
		return
	end

	t1.value83 = false
	t1.value84 = false

	local Character = t1.value6.Character

	if Character then
		local Humanoid = Character:FindFirstChildOfClass("Humanoid")

		if Humanoid then
			local t2 = {
				Enum.HumanoidStateType.Climbing,
				Enum.HumanoidStateType.FallingDown,
				Enum.HumanoidStateType.Flying,
				Enum.HumanoidStateType.Freefall,
				Enum.HumanoidStateType.GettingUp,
				Enum.HumanoidStateType.Jumping,
				Enum.HumanoidStateType.Landed,
				Enum.HumanoidStateType.Physics,
				Enum.HumanoidStateType.PlatformStanding,
				Enum.HumanoidStateType.Ragdoll,
				Enum.HumanoidStateType.Running,
				Enum.HumanoidStateType.RunningNoPhysics,
				Enum.HumanoidStateType.Seated,
				Enum.HumanoidStateType.StrafingNoPhysics,
				Enum.HumanoidStateType.Swimming
			}

			for _, v in ipairs(t2) do
				pcall(function()
					Humanoid:SetStateEnabled(v, true)
				end)
			end

			Humanoid.PlatformStand = false
			pcall(function()
				Humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
			end)
		end

		local Animate = Character:FindFirstChild("Animate")

		if Animate then
			Animate.Disabled = false
		end
	end

	if t1.value86 then
		t1.value86:Destroy()
	end

	if t1.value87 then
		t1.value87:Destroy()
	end

	if t1.value88 then
		t1.value88:Disconnect()
	end

	if not t1.value89 then
		return
	end

	t1.value89.Text = "ATIVAR FLY"
	t1.value89.BackgroundColor3 = Color3.fromRGB(0, 180, 100)
end
function t1.value92()
	if t1.value83 then
		return
	end

	local Character = t1.value6.Character
	local HumanoidRootPart

	if Character then
		HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
	else
		HumanoidRootPart = Character
	end

	local Humanoid

	if Character then
		Humanoid = Character:FindFirstChildOfClass("Humanoid")
	else
		Humanoid = Character
	end

	if not (HumanoidRootPart and Humanoid) then
		return
	end

	local value83 = true

	t1.value83 = value83
	t1.value84 = true
	task.spawn(function()
		local Heartbeat = t1.value2.Heartbeat
		local v307 = Heartbeat

		while true do
			local value84 = t1.value84

			if value84 then
				value84 = Character

				if value84 then
					value84 = Character.Parent

					if value84 then
						value84 = Humanoid

						if value84 then
							value84 = Humanoid.Parent
						end
					end
				end
			end

			if not value84 then
				return
			end

			Heartbeat = v307:Wait()

			if Humanoid.MoveDirection.Magnitude > 0 then
				Heartbeat = Character
				Heartbeat:TranslateBy(Humanoid.MoveDirection)
			end
		end
	end)

	local t3 = {
		Enum.HumanoidStateType.Climbing,
		Enum.HumanoidStateType.FallingDown,
		Enum.HumanoidStateType.Flying,
		Enum.HumanoidStateType.Freefall,
		Enum.HumanoidStateType.GettingUp,
		Enum.HumanoidStateType.Jumping,
		Enum.HumanoidStateType.Landed,
		Enum.HumanoidStateType.Physics,
		Enum.HumanoidStateType.PlatformStanding,
		Enum.HumanoidStateType.Ragdoll,
		Enum.HumanoidStateType.Running,
		Enum.HumanoidStateType.RunningNoPhysics,
		Enum.HumanoidStateType.Seated,
		Enum.HumanoidStateType.StrafingNoPhysics,
		Enum.HumanoidStateType.Swimming
	}

	for _, v in ipairs(t3) do
		pcall(function()
			Humanoid:SetStateEnabled(v, false)
		end)
	end

	Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)
	Humanoid.PlatformStand = true

	local v312 = Humanoid.RigType == Enum.HumanoidRigType.R6

	if v312 then
		v312 = Character:FindFirstChild("Torso")
	end

	local UpperTorso = v312 or Character:FindFirstChild("UpperTorso")

	if UpperTorso then
		local BodyGyro = Instance.new("BodyGyro", UpperTorso)

		BodyGyro.P = 90000
		BodyGyro.maxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
		BodyGyro.cframe = UpperTorso.CFrame

		local BodyVelocity = Instance.new("BodyVelocity", UpperTorso)

		BodyVelocity.velocity = Vector3.new(0, 0.1, 0)
		BodyVelocity.maxForce = Vector3.new(9000000000, 9000000000, 9000000000)
		t1.value2.RenderStepped:Connect(function()
			if t1.value83 then
				if not UpperTorso or (not UpperTorso.Parent or Humanoid.Health <= 0) then
					t1.value91()

					return
				else
					local CurrentCamera = workspace.CurrentCamera

					if CurrentCamera then
						BodyGyro.cframe = CurrentCamera.CFrame

						return
					else
						return
					end
				end
			end
		end)
	end

	if not t1.value89 then
		return
	end

	t1.value89.Text = "DESLIGAR FLY"
	t1.value89.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
end
function t1.value93()
	local value82 = t1.value82

	if value82 then
		value82 = t1.value82.Parent
	end

	if value82 then
		t1.value82:Destroy()
		t1.value82 = nil

		return
	end

	t1.value82 = Instance.new("ScreenGui")
	t1.value82.Name = "VMFlyUI"
	t1.value82.ResetOnSpawn = false
	t1.value82.Parent = t1.value5
	t1.value85 = t1.value85 or 1

	local Frame3 = Instance.new("Frame", t1.value82)

	Frame3.Size = UDim2.new(0, 200, 0, 125)
	Frame3.Position = UDim2.new(0, 14, 0.42, 0)
	Frame3.BackgroundColor3 = Color3.fromRGB(20, 22, 30)
	Frame3.BorderColor3 = Color3.fromRGB(0, 150, 220)
	Frame3.BorderSizePixel = 3
	Frame3.Active = true
	Frame3.Draggable = true
	Instance.new("UICorner", Frame3).CornerRadius = UDim.new(0, 8)

	local TextLabel = Instance.new("TextLabel", Frame3)

	TextLabel.Size = UDim2.new(1, 0, 0, 25)
	TextLabel.BackgroundColor3 = Color3.fromRGB(0, 100, 180)
	TextLabel.BorderSizePixel = 0
	TextLabel.Font = Enum.Font.GothamBold
	TextLabel.Text = "Fly - VMaster"
	TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel.TextSize = 14
	Instance.new("UICorner", TextLabel).CornerRadius = UDim.new(0, 8)
	t1.value89 = Instance.new("TextButton", Frame3)
	t1.value89.Size = UDim2.new(1, -20, 0, 28)
	t1.value89.Position = UDim2.new(0, 10, 0, 30)

	local value89 = t1.value89
	local s1 = "BackgroundColor3"
	local value83 = t1.value83

	if value83 then
		value83 = Color3.fromRGB(200, 60, 60)
	end

	value89[s1] = value83 or Color3.fromRGB(0, 180, 100)
	t1.value89.Text = t1.value83 and "DESLIGAR FLY" or "ATIVAR FLY"
	t1.value89.TextColor3 = Color3.fromRGB(255, 255, 255)
	t1.value89.Font = Enum.Font.GothamBold
	t1.value89.TextSize = 14
	Instance.new("UICorner", t1.value89).CornerRadius = UDim.new(0, 6)

	local TextButton = Instance.new("TextButton", Frame3)

	TextButton.Size = UDim2.new(0, 60, 0, 28)
	TextButton.Position = UDim2.new(0, 10, 0, 85)
	TextButton.BackgroundColor3 = Color3.fromRGB(0, 100, 180)
	TextButton.Text = "+ VEL"
	TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextButton.Font = Enum.Font.GothamBold
	TextButton.TextSize = 12
	Instance.new("UICorner", TextButton).CornerRadius = UDim.new(0, 6)
	t1.value90 = Instance.new("TextLabel", Frame3)
	t1.value90.Size = UDim2.new(0, 40, 0, 28)
	t1.value90.Position = UDim2.new(0.5, -20, 0, 85)
	t1.value90.BackgroundColor3 = Color3.fromRGB(30, 32, 42)
	t1.value90.BorderSizePixel = 0

	local value90 = t1.value90
	local value85 = t1.value85

	value90.Text = tostring(value85)
	t1.value90.TextColor3 = Color3.fromRGB(0, 200, 255)
	t1.value90.Font = Enum.Font.GothamBold
	t1.value90.TextSize = 16
	Instance.new("UICorner", t1.value90).CornerRadius = UDim.new(0, 6)

	local TextButton2 = Instance.new("TextButton", Frame3)

	TextButton2.Size = UDim2.new(0, 60, 0, 28)
	TextButton2.Position = UDim2.new(1, -70, 0, 85)
	TextButton2.BackgroundColor3 = Color3.fromRGB(0, 100, 180)
	TextButton2.Text = "- VEL"
	TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextButton2.Font = Enum.Font.GothamBold
	TextButton2.TextSize = 12
	Instance.new("UICorner", TextButton2).CornerRadius = UDim.new(0, 6)
	t1.value89.Activated:Connect(function()
		if t1.value83 then
			t1.value91()
		else
			t1.value92()
		end
	end)
	TextButton.Activated:Connect(function()
		t1.value85 = t1.value85 + 1

		local value902 = t1.value90
		local value852 = t1.value85

		value902.Text = tostring(value852)

		if not t1.value83 then
			return
		end

		t1.value84 = false
		task.wait(0.05)

		for _ = 1, t1.value85 do
			task.spawn(function()
				local Heartbeat = t1.value2.Heartbeat
				local value84 = true

				t1.value84 = value84

				local Character = t1.value6.Character
				local Humanoid

				if Character then
					Humanoid = Character:FindFirstChildOfClass("Humanoid")
				else
					Humanoid = Character
				end

				while true do
					local value842 = t1.value84

					if value842 then
						value842 = Heartbeat:Wait()

						if value842 then
							if Character then
								value842 = Character.Parent

								if value842 then
									if Humanoid then
										value842 = Humanoid.Parent
									else
										value842 = Humanoid
									end
								end
							else
								value842 = Character
							end
						end
					end

					if not value842 then
						return
					end

					if Humanoid.MoveDirection.Magnitude > 0 then
						Character:TranslateBy(Humanoid.MoveDirection)
					end
				end
			end)
		end
	end)
	TextButton2.Activated:Connect(function()
		if t1.value85 <= 1 then
			return
		end

		t1.value85 = t1.value85 - 1

		local value902 = t1.value90
		local value852 = t1.value85

		value902.Text = tostring(value852)

		if not t1.value83 then
			return
		end

		t1.value84 = false
		task.wait(0.05)

		for _ = 1, t1.value85 do
			task.spawn(function()
				local Heartbeat = t1.value2.Heartbeat
				local value84 = true

				t1.value84 = value84

				local Character = t1.value6.Character
				local Humanoid

				if Character then
					Humanoid = Character:FindFirstChildOfClass("Humanoid")
				else
					Humanoid = Character
				end

				while true do
					local value842 = t1.value84

					if value842 then
						value842 = Heartbeat.Wait(Heartbeat)

						if value842 then
							if Character then
								value842 = Character.Parent

								if value842 then
									if Humanoid then
										value842 = Humanoid.Parent
									else
										value842 = Humanoid
									end
								end
							else
								value842 = Character
							end
						end
					end

					if not value842 then
						return
					end

					if Humanoid.MoveDirection.Magnitude > 0 then
						Character:TranslateBy(Humanoid.MoveDirection)
					end
				end
			end)
		end
	end)
	t1.value6.CharacterAdded:Connect(function(character)
		task.wait(0.7)

		if character:FindFirstChild("Humanoid") then
			character.Humanoid.PlatformStand = false
		end

		if not character:FindFirstChild("Animate") then
			t1.value91()

			return
		end

		character.Animate.Disabled = false
		t1.value91()
	end)
end

t1.value65 = nil
t1.value80 = false

function t1.value94()
	if not (not t1.value18 or (not t1.value65 or t1.value80)) then
		local Character = t1.value6.Character

		if Character and Character:FindFirstChild("HumanoidRootPart") then
			if t1.value65.Character and t1.value65.Character:FindFirstChild("HumanoidRootPart") then
				Character.HumanoidRootPart.CFrame = t1.value65.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
				t1.value80 = true
				t1.value10("Teleporte p/ Kill", "Teleportado para o ultimo morto!", 2)

				return
			else
				t1.value65 = nil

				return
			end
		else
			return
		end
	end
end

local function v344(player)
	if player == t1.value6 then
		return
	end

	local function v345(character)
		local v346 = character.FindFirstChildOfClass(character, "Humanoid")

		if not v346 then
			return
		end

		v346.Died:Connect(function()
			local creator = v346:FindFirstChild("creator") or v346:FindFirstChild("Creator")

			if creator then
				creator = creator.Value == t1.value6
			end

			if not creator then
				return
			end

			t1.value94()
		end)
	end

	player.CharacterAdded:Connect(v345)

	if not player.Character then
		return
	end

	v345(player.Character)
end

t1.value1.PlayerAdded:Connect(v344)

for _, player in pairs(t1.value1:GetPlayers()) do
	v344(player)
end

t1.value95 = nil

function t1.value95(p20)
	local t4 = {}
	local Backpack = p20:FindFirstChild("Backpack")
	local v352, Name

	if not Backpack then
		if not p20.Character then
			while #t4 < 3 do
				table.insert(t4, "")
			end

			return #t4 == 0 and { "Sem inventario", "", "" } or t4
		end

		for _, child in pairs(p20.Character:GetChildren()) do
			if #t4 >= 3 then
				while #t4 < 3 do
					table.insert(t4, "")
				end

				return #t4 == 0 and { "Sem inventario", "", "" } or t4
			end

			if child:IsA("Tool") then
				v352 = false

				for _, v in pairs(t4) do
					if v == child.Name then
						v352 = true

						break
					end
				end

				if not v352 then
					Name = child.Name
					table.insert(t4, Name)
				end
			end
		end

		while #t4 < 3 do
			table.insert(t4, "")
		end

		return #t4 == 0 and { "Sem inventario", "", "" } or t4
	end

	local GetChildren = Backpack.GetChildren

	for _, v in pairs(GetChildren(Backpack)) do
		if #t4 >= 3 then
			break
		end

		if v:IsA("Tool") then
			local Name2 = v.Name

			table.insert(t4, Name2)
		end
	end

	if not p20.Character then
		while #t4 < 3 do
			table.insert(t4, "")
		end

		return #t4 == 0 and { "Sem inventario", "", "" } or t4
	end

	for _, child in pairs(p20.Character:GetChildren()) do
		if #t4 >= 3 then
			while #t4 < 3 do
				table.insert(t4, "")
			end

			return #t4 == 0 and { "Sem inventario", "", "" } or t4
		end

		if child:IsA("Tool") then
			v352 = false

			for _, v in pairs(t4) do
				if v == child.Name then
					v352 = true

					break
				end
			end

			if not v352 then
				Name = child.Name
				table.insert(t4, Name)
			end
		end
	end

	while #t4 < 3 do
		table.insert(t4, "")
	end

	return #t4 == 0 and { "Sem inventario", "", "" } or t4
end
function t1.value96()
	t1.value12 = not t1.value12

	if not t1.value12 then
		for k, v in pairs(t1.value11) do
			t1.value2:UnbindFromRenderStep("ESP_Update_" .. k)

			if v.billboard then
				v.billboard:Destroy()
			end

			t1.value11[k] = nil
		end

		t1.value10("ESP", "Desativado!", 2)

		return
	end

	local pairs_ = pairs
	local value1 = t1.value1

	for _, player in pairs_(value1.GetPlayers(value1)) do
		local Character = player ~= t1.value6 and player.Character

		if Character then
			Character = player.Character:FindFirstChild("Head")
		end

		if Character and not t1.value11[player.UserId] then
			local BillboardGui = Instance.new("BillboardGui", player.Character.Head)

			BillboardGui.Name = "ESP_Tag"
			BillboardGui.Size = UDim2.new(0, 180, 0, 80)
			BillboardGui.StudsOffset = Vector3.new(0, 2, 0)
			BillboardGui.AlwaysOnTop = true

			local TextLabel = Instance.new("TextLabel", BillboardGui)

			TextLabel.Size = UDim2.new(1, 0, 0, 24)
			TextLabel.BackgroundTransparency = 1
			TextLabel.TextColor3 = Color3.fromRGB(0, 170, 255)
			TextLabel.Font = Enum.Font.GothamBold
			TextLabel.TextStrokeTransparency = 0
			TextLabel.TextSize = 16

			local t5 = {}

			for i = 1, 3 do
				local TextLabel2 = Instance.new("TextLabel", BillboardGui)

				TextLabel2.Size = UDim2.new(1, 0, 0, 18)
				TextLabel2.Position = UDim2.new(0, 0, 0, (i - 1) * 18 + 24)
				TextLabel2.BackgroundColor3 = Color3.new(0, 0, 0)
				TextLabel2.BackgroundTransparency = 0.7
				TextLabel2.TextColor3 = Color3.new(1, 1, 1)
				TextLabel2.Font = Enum.Font.GothamBold
				TextLabel2.TextStrokeTransparency = 0
				TextLabel2.TextSize = 14
				TextLabel2.Text = ""
				table.insert(t5, TextLabel2)
			end

			t1.value11[player.UserId] = {
				billboard = BillboardGui,
				label = TextLabel,
				itemsLabels = t5
			}
			t1.value2:BindToRenderStep("ESP_Update_" .. player.UserId, 500, function()
				local Character2 = player.Character

				if Character2 then
					Character2 = player.Character:FindFirstChild("Head")

					if Character2 then
						Character2 = t1.value6.Character

						if Character2 then
							Character2 = t1.value6.Character:FindFirstChild("HumanoidRootPart")
						end
					end
				end

				if Character2 then
					local Magnitude = (player.Character.Head.Position - t1.value6.Character.HumanoidRootPart.Position).Magnitude
					local v380 = t1.value95(player)

					t1.value11[player.UserId].label.Text = player.Name .. " | " .. math.floor(Magnitude) .. "m"

					for i = 1, 3 do
						t1.value11[player.UserId].itemsLabels[i].Text = v380[i] == "" and "" or (v380[i] or "")
						t1.value11[player.UserId].itemsLabels[i].Visible = v380[i] ~= ""
					end

					return
				end

				t1.value2:UnbindFromRenderStep("ESP_Update_" .. player.UserId)

				local billboard = t1.value11[player.UserId]

				if billboard then
					billboard = t1.value11[player.UserId].billboard
				end

				if not billboard then
					t1.value11[player.UserId] = nil

					return
				end

				t1.value11[player.UserId].billboard:Destroy()
				t1.value11[player.UserId] = nil
			end)
		end
	end

	t1.value10("ESP", "Ativado!", 2)
end

t1.value97 = CFrame.new(-482.599213, 5.86549711, -45.7764244, 0, 0, -1, -1, 0, 0, 0, 1, 0)

local t6 = {
	CFrame = CFrame.new(-810.995605, 8.59072113, 49.6226997, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	Nome = "Posto 1"
}
local t7 = {
	CFrame = CFrame.new(-248.818588, 9.22138977, -103.539024, -1.1920929e-7, 0, 1.00000012, 0, 1, 0, -1.00000012, 0, -1.1920929e-7),
	Nome = "Posto 2"
}
local t8 = {
	CFrame = CFrame.new(-56.1872826, 8.85625839, 656.357788, -0.00758758467, 0.999942541, -0.0075875842, -0.740681767, -0.0107177189, -0.671770573, -0.671813309, 0.000522869348, 0.740720451),
	Nome = "Posto 3"
}

t1.value98 = nil
t1.value99 = nil
t1.value100 = { t6, t7, t8 }
t1.value99 = false
t1.value98 = nil
t1.value101 = false
t1.value102 = 5

function t1.value103(p21)
	local Character = t1.value6.Character

	if Character then
		Character = Character:FindFirstChild("HumanoidRootPart")
	end

	if not Character then
		return
	end

	local CFrame_ = Character.CFrame

	for i = 1, 10 do
		Character.CFrame = CFrame_:Lerp(p21, i / 10)
		pcall(function()
			Character.AssemblyLinearVelocity = Vector3.zero
			Character.AssemblyAngularVelocity = Vector3.zero
		end)
		task.wait(0.01)
	end

	Character.CFrame = p21
end
function t1.value104()
	t1.value99 = true

	if t1.value98 then
		t1.value98:Disconnect()
	end

	t1.value2.Heartbeat:Connect(function()
		if not t1.value99 then
			return
		end

		local Character = t1.value6.Character

		if Character then
			Character = Character:FindFirstChild("HumanoidRootPart")
		end

		if not Character then
			return
		end

		pcall(function()
			Character.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			Character.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
		end)
	end)
end
function t1.value105()
	t1.value99 = false

	if not t1.value98 then
		return
	end

	t1.value98:Disconnect()
	t1.value98 = nil
end
function t1.value106()
	local Modules = t1.value4:FindFirstChild("Modules")

	if Modules then
		Modules = Modules:FindFirstChild("InvRemotes")
	end

	if Modules then
		Modules = Modules:FindFirstChild("InvRequest")
	end

	if not Modules then
		return
	end

	pcall(function()
		Modules:InvokeServer("janemseimais", "Botijão de Gás")
	end)
end
function t1.value107()
	local Character = t1.value6.Character
	local Humanoid

	if Character then
		Humanoid = Character:FindFirstChildOfClass("Humanoid")
	else
		Humanoid = Character
	end

	if not (Character and Humanoid) then
		return
	end

	local Backpack = t1.value6:FindFirstChild("Backpack")

	if not Backpack then
		return
	end

	local BotijFfc3Ffa3oDeGFfc3Ffa1s = Backpack:FindFirstChild("Botijão de Gás") or Character:FindFirstChild("Botijão de Gás")

	if not BotijFfc3Ffa3oDeGFfc3Ffa1s then
		local GetChildren = Backpack.GetChildren

		for _, v in pairs(GetChildren(Backpack)) do
			if v:IsA("Tool") then
				local v398 = string.lower(v.Name)

				if string.find(v398, "botij", 1, true) or (string.find(v398, "gás", 1, true) or string.find(v398, "gas", 1, true)) then
					BotijFfc3Ffa3oDeGFfc3Ffa1s = v

					break
				end
			end
		end
	end

	if not BotijFfc3Ffa3oDeGFfc3Ffa1s then
		return
	end

	pcall(function()
		Humanoid:EquipTool(BotijFfc3Ffa3oDeGFfc3Ffa1s)
	end)
end
function t1.value108(p22, p23)
	local v399 = p23 or 15
	local v400 = nil

	for _, descendant in pairs(workspace:GetDescendants()) do
		local isProximityPrompt = descendant:IsA("ProximityPrompt")

		if isProximityPrompt then
			isProximityPrompt = descendant.Enabled
		end

		if isProximityPrompt then
			local Parent = descendant.Parent
			local isBasePart

			if Parent then
				isBasePart = Parent:IsA("BasePart")
			else
				isBasePart = Parent
			end

			if isBasePart then
				local Magnitude = (Parent.Position - p22).Magnitude

				if Magnitude < v399 then
					v400 = descendant
					v399 = Magnitude
				end
			end
		end
	end

	if not v400 then
		return false
	end

	pcall(function()
		fireproximityprompt(v400)
	end)

	return true
end
function t1.value109()
	local t9 = {}

	for _, v in ipairs(t1.value100) do
		local v410 = false

		for _, descendant in ipairs(workspace:GetDescendants()) do
			local isProximityPrompt = descendant:IsA("ProximityPrompt")

			if isProximityPrompt then
				isProximityPrompt = descendant.Enabled
			end

			if isProximityPrompt then
				local Parent = descendant.Parent
				local isBasePart

				if Parent then
					isBasePart = Parent:IsA("BasePart")
				else
					isBasePart = Parent
				end

				if isBasePart and (Parent.Position - v.CFrame.Position).Magnitude <= 20 then
					v410 = true

					break
				end
			end
		end

		if v410 then
			table.insert(t9, v)
		end
	end

	return t9
end

local function v416()
	while true do
		while true do
			if not t1.value101 then
				t1.value105()

				return
			end

			t1.value104()
			t1.value103(t1.value97)
			task.wait(0.4)

			if not t1.value101 then
				t1.value105()

				return
			end

			t1.value106()
			t1.value107()
			task.wait(0.2)
			t1.value108(t1.value97.Position, 18)
			task.wait(0.3)
			t1.value106()
			t1.value107()
			task.wait(0.5)

			local v417 = t1.value109()

			if #v417 == 0 then
				break
			end

			for _, v in ipairs(v417) do
				if not t1.value101 then
					break
				end

				t1.value104()
				t1.value103(v.CFrame)
				task.wait(0.4)
				t1.value107()
				task.wait(0.2)
				t1.value108(v.CFrame.Position, 18)
				task.wait(0.5)
				t1.value10("Farm Gas", "Entregue no " .. v.Nome .. ". Cooldown 5s...", 2)
				task.wait(t1.value102)
			end
		end

		t1.value10("Farm Gas", "Nenhum ponto ativo, aguardando...", 2)
		task.wait(t1.value102)
	end
end

function t1.value110()
	t1.value101 = not t1.value101

	if t1.value101 then
		task.spawn(v416)
		t1.value10("Farm Gas Avancado", "Ativado! Detectando ponto ativo...", 2)
	else
		t1.value105()
		t1.value10("Farm Gas Avancado", "Desativado!", 2)
	end
end

local ScreenGui = Instance.new("ScreenGui", t1.value5)

ScreenGui.Name = "SpectreHubUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Enabled = true
t1.value111 = Instance.new("Frame", ScreenGui)
t1.value111.Size = UDim2.new(0, 600, 0, 350)
t1.value111.Position = UDim2.new(0.5, -300, 0.5, -175)
t1.value111.BackgroundColor3 = Color3.fromRGB(0, 50, 100)
t1.value111.BorderSizePixel = 0
t1.value111.Active = true
t1.value111.Draggable = true
Instance.new("UICorner", t1.value111).CornerRadius = UDim.new(0, 6)

local TextButton = Instance.new("TextButton", t1.value111)

TextButton.Size = UDim2.new(0, 30, 0, 30)
TextButton.Position = UDim2.new(1, -40, 0, 10)
TextButton.BackgroundColor3 = Color3.fromRGB(0, 80, 160)
TextButton.Text = "-"
TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
TextButton.Font = Enum.Font.GothamBold
TextButton.TextSize = 16
Instance.new("UICorner", TextButton).CornerRadius = UDim.new(0, 4)
t1.value112 = Instance.new("TextButton", ScreenGui)
t1.value112.Size = UDim2.new(0, 40, 0, 40)
t1.value112.Position = UDim2.new(1, -50, 0, 10)
t1.value112.BackgroundColor3 = Color3.fromRGB(0, 80, 160)
t1.value112.Text = "R"
t1.value112.TextColor3 = Color3.fromRGB(255, 255, 255)
t1.value112.Font = Enum.Font.GothamBold
t1.value112.TextSize = 16
t1.value112.Visible = false
Instance.new("UICorner", t1.value112).CornerRadius = UDim.new(0, 8)

local Frame3 = Instance.new("Frame", t1.value111)

Frame3.Size = UDim2.new(0, 160, 1, -40)
Frame3.Position = UDim2.new(0, 0, 0, 40)
Frame3.BackgroundColor3 = Color3.fromRGB(0, 70, 140)
Instance.new("UICorner", Frame3).CornerRadius = UDim.new(0, 4)

local TextLabel = Instance.new("TextLabel", t1.value111)

TextLabel.Text = "Spectre Hub"
TextLabel.Size = UDim2.new(1, -50, 0, 30)
TextLabel.Position = UDim2.new(0, 10, 0, 10)
TextLabel.BackgroundTransparency = 1
TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TextLabel.Font = Enum.Font.GothamBold
TextLabel.TextSize = 18
TextLabel.TextXAlignment = Enum.TextXAlignment.Left
t1.value113 = nil
t1.value114 = {}

for i, v in ipairs({
	"Combate",
	"Esp",
	"Teleport",
	"Auto Farms",
	"Op",
	"Empregos",
	"Config"
}) do
	local TextButton2 = Instance.new("TextButton", Frame3)

	TextButton2.Size = UDim2.new(1, -10, 0, 30)
	TextButton2.Position = UDim2.new(0, 5, 0, (i - 1) * 35)
	TextButton2.BackgroundColor3 = Color3.fromRGB(0, 80, 160)
	TextButton2.Text = v
	TextButton2.TextColor3 = Color3.fromRGB(200, 200, 200)
	TextButton2.Font = Enum.Font.Gotham
	TextButton2.TextSize = 14
	Instance.new("UICorner", TextButton2).CornerRadius = UDim.new(0, 4)

	local Frame4 = Instance.new("Frame", t1.value111)

	Frame4.Size = UDim2.new(1, -170, 1, -50)
	Frame4.Position = UDim2.new(0, 170, 0, 40)
	Frame4.BackgroundTransparency = 1
	Frame4.Visible = false

	local ScrollingFrame = Instance.new("ScrollingFrame", Frame4)

	ScrollingFrame.Size = UDim2.new(1, 0, 1, 0)
	ScrollingFrame.BackgroundTransparency = 1
	ScrollingFrame.ScrollBarThickness = 5
	ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
	t1.value114[v] = ScrollingFrame
	TextButton2.MouseButton1Click:Connect(function()
		if not t1.value113 then
			Frame4.Visible = true
			t1.value113 = v

			return
		end

		t1.value114[t1.value113].Parent.Visible = false
		Frame4.Visible = true
		t1.value113 = v
	end)
end

local function toggleValue28()
	t1.value28 = not t1.value28
	t1.value111.Visible = not t1.value28
	t1.value112.Visible = t1.value28
end

TextButton.MouseButton1Click:Connect(toggleValue28)
t1.value112.MouseButton1Click:Connect(toggleValue28)

local t10 = {
	{
		Text = "Aimbot PC",
		Type = "Toggle"
	},
	{
		Text = "Aimbot Mobile",
		Type = "Toggle"
	},
	{
		Text = "Auto Roubar",
		Type = "Toggle"
	},
	{
		Text = "Revistar Automatico",
		Type = "Toggle"
	},
	{
		Text = "Teleporte p/ Kill",
		Type = "Toggle"
	},
	{
		Text = "Auto-Kick Vida",
		Type = "Toggle"
	},
	{
		Text = "Anti-Staff",
		Type = "Toggle"
	},
	{
		Text = "Fly",
		Type = "Toggle"
	},
	{
		Text = "Limite de Vida",
		Type = "Slider",
		Value = 10,
		Min = 1,
		Max = 100
	}
}

local function v431(p24, p25, p26)
	if p25.Type == "Button" then
		local TextButton2 = Instance.new("TextButton", p24)

		TextButton2.Size = UDim2.new(1, -10, 0, 30)
		TextButton2.Position = UDim2.new(0, 5, 0, (p26 - 1) * 40)
		TextButton2.BackgroundColor3 = Color3.fromRGB(0, 80, 160)
		TextButton2.Text = p25.Text
		TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextButton2.Font = Enum.Font.Gotham
		TextButton2.TextSize = 14
		Instance.new("UICorner", TextButton2).CornerRadius = UDim.new(0, 4)

		return TextButton2
	elseif p25.Type == "Toggle" then
		local TextButton2 = Instance.new("TextButton", p24)

		TextButton2.Size = UDim2.new(0.85, -10, 0, 30)
		TextButton2.Position = UDim2.new(0, 5, 0, (p26 - 1) * 40)
		TextButton2.BackgroundColor3 = Color3.fromRGB(0, 80, 160)
		TextButton2.Text = p25.Text
		TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextButton2.Font = Enum.Font.Gotham
		TextButton2.TextSize = 14
		Instance.new("UICorner", TextButton2).CornerRadius = UDim.new(0, 4)

		local TextButton3 = Instance.new("TextButton", p24)

		TextButton3.Size = UDim2.new(0.15, -5, 0, 30)
		TextButton3.Position = UDim2.new(0.85, 0, 0, (p26 - 1) * 40)
		TextButton3.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
		TextButton3.Text = ""
		Instance.new("UICorner", TextButton3).CornerRadius = UDim.new(0, 4)

		return TextButton2, TextButton3
	elseif p25.Type == "Slider" then
		local TextLabel2 = Instance.new("TextLabel", p24)

		TextLabel2.Size = UDim2.new(1, -10, 0, 20)
		TextLabel2.Position = UDim2.new(0, 5, 0, (p26 - 1) * 40)
		TextLabel2.BackgroundTransparency = 1

		local Text = p25.Text
		local Value = p25.Value

		TextLabel2.Text = Text .. " " .. tostring(Value)
		TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel2.Font = Enum.Font.Gotham
		TextLabel2.TextSize = 14
		TextLabel2.TextXAlignment = Enum.TextXAlignment.Left

		local TextBox = Instance.new("TextBox", p24)

		TextBox.Size = UDim2.new(1, -10, 0, 20)
		TextBox.Position = UDim2.new(0, 5, 0, (p26 - 1) * 40 + 20)
		TextBox.BackgroundColor3 = Color3.fromRGB(0, 120, 255)

		local Value2 = p25.Value

		TextBox.Text = tostring(Value2)
		TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextBox.Font = Enum.Font.Gotham
		TextBox.TextSize = 14
		Instance.new("UICorner", TextBox).CornerRadius = UDim.new(0, 4)

		return TextLabel2, TextBox
	else
		return
	end
end

for i, v in ipairs(t10) do
	if v.Type == "Toggle" then
		local _, v443 = v431(t1.value114.Combate, v, i)
		local u444 = false

		v443.MouseButton1Click:Connect(function()
			u444 = not u444

			local v445 = v443
			local color3 = u444

			if color3 then
				color3 = Color3.fromRGB(0, 120, 255)
			end

			v445.BackgroundColor3 = color3 or Color3.fromRGB(0, 100, 200)

			if v.Text == "Aimbot PC" then
				local v447 = u444

				t1.value10("Aimbot PC", v447 and "Ativado!" or v447 or "Desativado!", 2)

				return
			end

			if v.Text == "Aimbot Mobile" then
				t1.value68()

				return
			end

			if v.Text == "Auto Roubar" then
				t1.value70()

				return
			end

			if v.Text == "Revistar Automatico" then
				t1.value73()

				return
			end

			if v.Text == "Teleporte p/ Kill" then
				t1.value10("Teleporte p/ Kill", u444 and "Ativado!" or "Desativado!", 2)

				return
			end

			if v.Text == "Auto-Kick Vida" then
				t1.value36()

				return
			end

			if v.Text == "Anti-Staff" then
				t1.value81()

				return
			end

			if v.Text ~= "Fly" then
				return
			end

			t1.value93()
		end)
	elseif v.Type == "Slider" then
		local v448, v449 = v431(t1.value114.Combate, v, i)

		v449.FocusLost:Connect(function(enterPressed)
			if not enterPressed then
				return
			end

			local value29 = tonumber(v449.Text)
			local v451

			if value29 then
				if v.Min <= value29 then
					v451 = value29 <= v.Max
				else
					v451 = false
				end
			else
				v451 = value29
			end

			if v451 then
				t1.value29 = value29

				local v452 = v448
				local Text = v.Text
				local value292 = t1.value29

				v452.Text = Text .. " " .. tostring(value292)

				return
			end

			local v455 = v449
			local value292 = t1.value29

			v455.Text = tostring(value292)
		end)
	end
end

t1.value114.Combate.CanvasSize = UDim2.new(0, 0, 0, #t10 * 40)

local t11 = {
	{
		Text = "ESP Ativar",
		Type = "Toggle"
	},
	{
		Text = "Hitbox",
		Type = "Toggle"
	},
	{
		Text = "Tamanho Da Hitbox",
		Type = "Slider",
		Value = 5,
		Min = 1,
		Max = 500
	},
	{
		Text = "Transparencia Hitbox",
		Type = "Slider",
		Value = 0.2,
		Min = 0,
		Max = 1
	}
}

for i, v in ipairs(t11) do
	if v.Type == "Toggle" then
		local _, v461 = v431(t1.value114.Esp, v, i)
		local u462 = false

		v461.MouseButton1Click:Connect(function()
			u462 = not u462

			local v463 = v461
			local color3 = u462

			if color3 then
				color3 = Color3.fromRGB(0, 120, 255)
			end

			v463.BackgroundColor3 = color3 or Color3.fromRGB(0, 100, 200)

			if v.Text == "ESP Ativar" then
				t1.value96()

				return
			end

			if v.Text ~= "Hitbox" then
				return
			end

			t1.value55()
		end)
	elseif v.Type == "Slider" then
		local v465, v466 = v431(t1.value114.Esp, v, i)

		v466.FocusLost:Connect(function(enterPressed)
			if not enterPressed then
				return
			end

			local value14 = tonumber(v466.Text)
			local v468

			if value14 then
				if v.Min <= value14 then
					v468 = value14 <= v.Max
				else
					v468 = false
				end
			else
				v468 = value14
			end

			if v468 then
				if v.Text == "Tamanho Da Hitbox" then
					t1.value14 = value14
				else
					if v.Text ~= "Transparencia Hitbox" then
						v465.Text = v.Text .. " " .. tostring(value14)

						return
					end

					t1.value15 = value14
				end

				v465.Text = v.Text .. " " .. tostring(value14)

				return
			end

			if v.Text == "Tamanho Da Hitbox" then
				local v469 = v466
				local value142 = t1.value14

				v469.Text = tostring(value142)

				return
			end

			local v471 = v466
			local value15 = t1.value15

			v471.Text = tostring(value15)
		end)
	end
end

t1.value114.Esp.CanvasSize = UDim2.new(0, 0, 0, #t11 * 40)

for i, v in ipairs(t1.value31) do
	local TextButton2 = Instance.new("TextButton", t1.value114.Teleport)

	TextButton2.Size = UDim2.new(1, -10, 0, 30)
	TextButton2.Position = UDim2.new(0, 5, 0, (i - 1) * 40)
	TextButton2.BackgroundColor3 = Color3.fromRGB(0, 80, 160)
	TextButton2.Text = v.Name
	TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextButton2.Font = Enum.Font.Gotham
	TextButton2.TextSize = 14
	Instance.new("UICorner", TextButton2).CornerRadius = UDim.new(0, 4)
	TextButton2.MouseButton1Click:Connect(function()
		local function v476()
			local Character = t1.value6.Character

			if Character then
				Character = t1.value6.Character:FindFirstChild("HumanoidRootPart")
			end

			if not Character then
				return
			end

			t1.value6.Character.HumanoidRootPart.CFrame = v.CFrame
		end

		pcall(v476)
		t1.value10("Teleport", "Teleportado para " .. v.Name .. "!", 2)
	end)
end

t1.value114.Teleport.CanvasSize = UDim2.new(0, 0, 0, #t1.value31 * 40)

local t12 = {
	{
		Text = "Injetar Farms NECESSARIO",
		Type = "Toggle"
	},
	{
		Text = "Auto-Colect Gari",
		Type = "Toggle"
	},
	{
		Text = "Auto-Colect Minerador",
		Type = "Toggle"
	},
	{
		Text = "Auto Farm Fazenda",
		Type = "Toggle"
	},
	{
		Text = "Salvar Farm Posicao da Fac",
		Type = "Button"
	},
	{
		Text = "Auto Farm Pecas",
		Type = "Toggle"
	},
	{
		Text = "Auto Click",
		Type = "Toggle"
	},
	{
		Text = "Farm Gas",
		Type = "Toggle"
	},
	{
		Text = "Auto Farm Planta",
		Type = "Toggle"
	}
}

for i, v in ipairs(t12) do
	if v.Type == "Button" then
		v431(t1.value114["Auto Farms"], v, i).MouseButton1Click:Connect(function()
			if v.Text ~= "Salvar Farm Posicao da Fac" then
				return
			end

			local function v481()
				local Character = t1.value6.Character
				local HumanoidRootPart

				if Character then
					HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
				else
					HumanoidRootPart = Character
				end

				if not HumanoidRootPart then
					return
				end

				local _ = Character.HumanoidRootPart.CFrame
			end

			if pcall(v481) then
				t1.value10("Posicao Salva", "Posicao salva com sucesso!", 2)

				return
			end

			t1.value10("Erro", "Falha ao salvar", 2)
		end)
	elseif v.Type == "Toggle" then
		local _, v486 = v431(t1.value114["Auto Farms"], v, i)
		local u487 = false

		v486.MouseButton1Click:Connect(function()
			u487 = not u487

			local v488 = v486
			local color3 = u487

			if color3 then
				color3 = Color3.fromRGB(0, 120, 255)
			end

			v488.BackgroundColor3 = color3 or Color3.fromRGB(0, 100, 200)

			if v.Text == "Injetar Farms NECESSARIO" then
				t1.value52()

				return
			end

			if v.Text == "Auto-Colect Gari" then
				t1.value46()

				return
			end

			if v.Text == "Auto-Colect Minerador" then
				t1.value48()

				return
			end

			if v.Text == "Auto Farm Fazenda" then
				t1.value49()

				return
			end

			if v.Text == "Auto Farm Pecas" then
				t1.value50()

				return
			end

			if v.Text == "Auto Click" then
				t1.value51()

				return
			end

			if v.Text == "Farm Gas" then
				t1.value110()

				return
			end

			if v.Text ~= "Auto Farm Planta" then
				return
			end

			t1.value44()
		end)
	end
end

t1.value114["Auto Farms"].CanvasSize = UDim2.new(0, 0, 0, #t12 * 40)

local t13 = {
	{
		Text = "No Clip",
		Type = "Toggle"
	},
	{
		Text = "Lavar Dinheiro Sujo",
		Type = "Button"
	}
}

for i, v in ipairs(t13) do
	if v.Type == "Toggle" then
		local _, v494 = v431(t1.value114.Op, v, i)
		local u495 = false

		v494.MouseButton1Click:Connect(function()
			u495 = not u495

			local v496 = v494
			local color3 = u495

			if color3 then
				color3 = Color3.fromRGB(0, 120, 255)
			end

			v496.BackgroundColor3 = color3 or Color3.fromRGB(0, 100, 200)

			if v.Text ~= "No Clip" then
				return
			end

			t1.value10("No Clip", u495 and "Ativado!" or "Desativado!", 2)
		end)
	elseif v.Type == "Button" then
		v431(t1.value114.Op, v, i).MouseButton1Click:Connect(function()
			if v.Text ~= "Lavar Dinheiro Sujo" then
				return
			end

			t1.value37()
		end)
	end
end

t1.value114.Op.CanvasSize = UDim2.new(0, 0, 0, #t13 * 40)

local t14 = {
	{
		Text = "Selecionar Emprego",
		Type = "Button"
	}
}

for i, v in ipairs(t14) do
	v431(t1.value114.Empregos, v, i).MouseButton1Click:Connect(function()
		t1.value10("Empregos", "Funcao nao implementada!", 2)
	end)
end

t1.value114.Empregos.CanvasSize = UDim2.new(0, 0, 0, #t14 * 40)

if not t1.value114.Combate then
	return
end

t1.value114.Combate.Parent.Visible = true
