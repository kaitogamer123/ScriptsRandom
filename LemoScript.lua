local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local targetGuiContainer = (syn and syn.protect_gui and CoreGui) or CoreGui or playerGui

if targetGuiContainer:FindFirstChild("MultiSpamGui") then
	targetGuiContainer.MultiSpamGui:Destroy()
end

local myTycoon = nil
local function findMyTycoon()
	for _, obj in ipairs(workspace:GetChildren()) do
		if obj.Name:match("Tycoon") or obj:FindFirstChild("Owner") or obj:FindFirstChild("Values") then
			local owner = obj:FindFirstChild("Owner") or obj:FindFirstChild("OwnerValue")
			if owner and (owner.Value == player or owner.Value == player.Name) then
				return obj
			end
			local values = obj:FindFirstChild("Values")
			if values and values:FindFirstChild("Owner") and (values.Owner.Value == player or values.Owner.Value == player.Name) then
				return obj
			end
		end
	end
	if workspace:FindFirstChild(player.Name .. "'s Tycoon") then
		return workspace[player.Name .. "'s Tycoon"]
	end
	return nil
end

myTycoon = findMyTycoon()
local currentWalkSpeed = 16 -- Стандартная скорость игрока в Roblox
local currentAutobuyDelay = 1.5 -- Дефолтный кулдаун для автовыкупа
local currentUpgradeAmount = 5 -- Значение аргумента по умолчанию
local currentDelay = 0.01
local States = {
	Stand = false,
	Dash = false,
	Depot = false,
	Trading = false,
	Labs = false,
	Robotics = false,
	Trees = false,
	Autobuy = false,
	NoClip = false,     
	InfJump = false,    
	Speedhack = false,
	Maze = false
}
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MultiSpamGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = targetGuiContainer

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 465, 0, 715) -- Увеличили высоту под новое поле ввода
Frame.Position = UDim2.new(0.5, -120, 0.2, 0)
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui

local FrameCorner = Instance.new("UICorner")
FrameCorner.CornerRadius = UDim.new(0, 12)
FrameCorner.Parent = Frame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 35)
Title.BackgroundTransparency = 1
Title.Text = "Le31zy HUB"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 15
Title.Font = Enum.Font.SourceSansBold
Title.Parent = Frame

local function createSpamButton(name, text, posY, remoteKey)
	local btn = Instance.new("TextButton")
	btn.Name = name
	btn.Size = UDim2.new(0, 210, 0, 40)
	btn.Position = UDim2.new(0, 15, 0, posY) -- ИСПРАВЛЕНО: жёсткий отступ слева 15 пикселей
	btn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
	btn.Text = text .. ": ВЫКЛ"
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.TextSize = 14
	btn.Font = Enum.Font.SourceSansBold
	btn.Parent = Frame

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = btn

	btn.MouseButton1Click:Connect(function()
		States[remoteKey] = not States[remoteKey]
		if States[remoteKey] then
			btn.Text = text .. ": РАБОТАЕТ"
			btn.BackgroundColor3 = Color3.fromRGB(40, 180, 40)
		else
			btn.Text = text .. ": ВЫКЛ"
			btn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
		end
	end)
end
-- ==========================================
-- ФУНКЦИЯ ДЛЯ КНОПОК ВТОРОГО СТОЛБИКА (СПРАВА)
-- ==========================================
local function createRightButton(name, text, posY, remoteKey)
	local btn = Instance.new("TextButton")
	btn.Name = name
	btn.Size = UDim2.new(0, 210, 0, 40)
	btn.Position = UDim2.new(0, 240, 0, posY) -- Сдвиг вправо на 240 пикселей
	btn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
	btn.Text = text .. ": ВЫКЛ"
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.TextSize = 14
	btn.Font = Enum.Font.SourceSansBold
	btn.Parent = Frame

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = btn

	btn.MouseButton1Click:Connect(function()
		States[remoteKey] = not States[remoteKey]
		if States[remoteKey] then
			btn.Text = text .. ": РАБОТАЕТ"
			btn.BackgroundColor3 = Color3.fromRGB(40, 180, 40)
		else
			btn.Text = text .. ": ВЫКЛ"
			btn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
		end
	end)
end

-- ==========================================
-- СОЗДАНИЕ ТРЕХ КНОПОК В ОДИН РЯД (Y = 395)
-- ==========================================
local function createMiniButton(text, posX, width, remoteKey)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, width, 0, 40)
	btn.Position = UDim2.new(0, posX, 0, 395) -- Высота 395
	btn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
	btn.Text = text
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.TextSize = 12
	btn.Font = Enum.Font.SourceSansBold
	btn.Parent = Frame

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = btn

	btn.MouseButton1Click:Connect(function()
		States[remoteKey] = not States[remoteKey]
		if States[remoteKey] then
			btn.BackgroundColor3 = Color3.fromRGB(40, 180, 40)
		else
			btn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
		end
	end)
end
-- Вставь этот кусок туда, где у тебя создаются все кнопки (высота Y = 45, правый ряд)
local MazeTpBtn = Instance.new("TextButton")
MazeTpBtn.Name = "MazeTpBtn"
MazeTpBtn.Size = UDim2.new(0, 210, 0, 40)
MazeTpBtn.Position = UDim2.new(0, 240, 0, 45) -- Координата X = 240 (правый ряд)
MazeTpBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40) -- Красная по дефолту
MazeTpBtn.Text = "Собрать награды"
MazeTpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MazeTpBtn.TextSize = 14
MazeTpBtn.Font = Enum.Font.SourceSansBold
MazeTpBtn.Parent = Frame

local MazeCorner = Instance.new("UICorner")
MazeCorner.CornerRadius = UDim.new(0, 8)
MazeCorner.Parent = MazeTpBtn

-- Распределяем 3 кнопки по ширине с ровными отступами по 8 пикселей:
createMiniButton("NoClip", 15, 64, "NoClip")
createMiniButton("InfJump", 87, 64, "InfJump")
createMiniButton("SpeedHack", 159, 66, "Speedhack")

createSpamButton("StandBtn", "Lemon Stand", 45, "Stand")
createSpamButton("DashBtn", "Lemon Dash", 95, "Dash")
createSpamButton("DepotBtn", "Lemon Depot", 145, "Depot")
createSpamButton("TradingBtn", "Lemon Trading", 195, "Trading")
createSpamButton("LabsBtn", "Lemon Labs", 245, "Labs")
createSpamButton("RoboticsBtn", "Lemon Robotics", 295, "Robotics")
createSpamButton("TreesBtn", "Авто лимоны", 345, "Trees")
createSpamButton("AutobuyBtn", "Автопрокачка базы", 445, "Autobuy")

local SliderLabel = Instance.new("TextLabel")
SliderLabel.Size = UDim2.new(1, 0, 0, 20)
SliderLabel.Position = UDim2.new(0, 0, 0, 495)
SliderLabel.BackgroundTransparency = 1
SliderLabel.Text = "Скорость апгрейдов: Макс"
SliderLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
SliderLabel.TextSize = 12
SliderLabel.Font = Enum.Font.SourceSans
SliderLabel.Parent = Frame

local SliderFrame = Instance.new("Frame")
SliderFrame.Size = UDim2.new(0, 210, 0, 8)
SliderFrame.Position = UDim2.new(0.5, -105, 0, 520)
SliderFrame.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
SliderFrame.BorderSizePixel = 0
SliderFrame.Parent = Frame

local SliderCorner = Instance.new("UICorner")
SliderCorner.CornerRadius = UDim.new(1, 0)
SliderCorner.Parent = SliderFrame

local SliderButton = Instance.new("TextButton")
SliderButton.Size = UDim2.new(0, 16, 0, 16)
SliderButton.Position = UDim2.new(0, -8, 0.5, -8)
SliderButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SliderButton.Text = ""
SliderButton.Parent = SliderFrame

local ButtonCorner2 = Instance.new("UICorner")
ButtonCorner2.CornerRadius = UDim.new(1, 0)
ButtonCorner2.Parent = SliderButton

local isDragging = false
SliderButton.MouseButton1Down:Connect(function() isDragging = true end)
UserInputService.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 then isDragging = false end end)

UserInputService.InputChanged:Connect(function(input)
	if isDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local mousePos = input.Position.X
		local sliderPos = SliderFrame.AbsolutePosition.X
		local sliderWidth = SliderFrame.AbsoluteSize.X
		local percentage = math.clamp((mousePos - sliderPos) / sliderWidth, 0, 1)
		
		SliderButton.Position = UDim2.new(percentage, -8, 0.5, -8)
		currentDelay = 0.01 + (percentage * 0.3)
		if percentage < 0.05 then
			SliderLabel.Text = "Скорость апгрейдов: Макс"
			currentDelay = 0.01
		else
			SliderLabel.Text = string.format("Задержка апгрейдов: %.2f сек", currentDelay)
		end
	end
end)
-- ==========================================
-- СОЗДАНИЕ СЛАЙДЕРА №2 (КУЛДАУН АВТОВЫКУПА)
-- ==========================================
local SliderLabel2 = Instance.new("TextLabel")
SliderLabel2.Size = UDim2.new(1, 0, 0, 20)
SliderLabel2.Position = UDim2.new(0, 0, 0, 545) -- Высота надписи
SliderLabel2.BackgroundTransparency = 1
SliderLabel2.Text = "Кулдаун автовыкупа: 1.50 сек"
SliderLabel2.TextColor3 = Color3.fromRGB(200, 200, 200)
SliderLabel2.TextSize = 12
SliderLabel2.Font = Enum.Font.SourceSans
SliderLabel2.Parent = Frame

local SliderFrame2 = Instance.new("Frame")
SliderFrame2.Size = UDim2.new(0, 210, 0, 8)
SliderFrame2.Position = UDim2.new(0.5, -105, 0, 570) -- Высота полоски
SliderFrame2.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
SliderFramePixel = 0
SliderFrame2.BorderSizePixel = 0
SliderFrame2.Parent = Frame

local SliderCorner2 = Instance.new("UICorner")
SliderCorner2.CornerRadius = UDim.new(1, 0)
SliderCorner2.Parent = SliderFrame2

local SliderButton2 = Instance.new("TextButton")
SliderButton2.Size = UDim2.new(0, 16, 0, 16)
-- Ставим ползунок примерно по центру (на 1.5 секунды) при старте:
SliderButton2.Position = UDim2.new(0.28, -8, 0.5, -8) 
SliderButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SliderButton2.Text = ""
SliderButton2.Parent = SliderFrame2

local ButtonCorner2_2 = Instance.new("UICorner")
ButtonCorner2_2.CornerRadius = UDim.new(1, 0)
ButtonCorner2_2.Parent = SliderButton2

local isDragging2 = false
SliderButton2.MouseButton1Down:Connect(function() isDragging2 = true end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		isDragging2 = false
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if isDragging2 and input.UserInputType == Enum.UserInputType.MouseMovement then
		local mousePos = input.Position.X
		local sliderPos = SliderFrame2.AbsolutePosition.X
		local sliderWidth = SliderFrame2.AbsoluteSize.X
		local percentage = math.clamp((mousePos - sliderPos) / sliderWidth, 0, 1)
		
		SliderButton2.Position = UDim2.new(percentage, -8, 0.5, -8)
		
		-- Формула: минимум 0.1 сек, максимум 5.0 сек
		currentAutobuyDelay = 0.1 + (percentage * 4.9)
		SliderLabel2.Text = string.format("Кулдаун автовыкупа: %.2f сек", currentAutobuyDelay)
	end
end)
-- ==========================================
-- КОД ТРЕТЬЕГО СЛАЙДЕРА (СКОРОСТЬ БЕГА)
-- ==========================================
local SliderLabel3 = Instance.new("TextLabel")
SliderLabel3.Size = UDim2.new(1, 0, 0, 20)
SliderLabel3.Position = UDim2.new(0, 0, 0, 585) -- Высота надписи скорости
SliderLabel3.BackgroundTransparency = 1
SliderLabel3.Text = "Скорость бега: 16"
SliderLabel3.TextColor3 = Color3.fromRGB(200, 200, 200)
SliderLabel3.TextSize = 12
SliderLabel3.Font = Enum.Font.SourceSans
SliderLabel3.Parent = Frame

local SliderFrame3 = Instance.new("Frame")
SliderFrame3.Size = UDim2.new(0, 210, 0, 8)
SliderFrame3.Position = UDim2.new(0.5, -105, 0, 610) -- Высота полоски скорости
SliderFrame3.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
SliderFrame3.BorderSizePixel = 0
SliderFrame3.Parent = Frame

local SliderCorner3 = Instance.new("UICorner")
SliderCorner3.CornerRadius = UDim.new(1, 0)
SliderCorner3.Parent = SliderFrame3

local SliderButton3 = Instance.new("TextButton")
SliderButton3.Size = UDim2.new(0, 16, 0, 16)
SliderButton3.Position = UDim2.new(0, -8, 0.5, -8) 
SliderButton3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SliderButton3.Text = ""
SliderButton3.Parent = SliderFrame3

local ButtonCorner3 = Instance.new("UICorner")
ButtonCorner3.CornerRadius = UDim.new(1, 0)
ButtonCorner3.Parent = SliderButton3

local isDragging3 = false
SliderButton3.MouseButton1Down:Connect(function() isDragging3 = true end)
UserInputService.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 then isDragging3 = false end end)

UserInputService.InputChanged:Connect(function(input)
	if isDragging3 and input.UserInputType == Enum.UserInputType.MouseMovement then
		local mousePos = input.Position.X
		local sliderPos = SliderFrame3.AbsolutePosition.X
		local sliderWidth = SliderFrame3.AbsoluteSize.X
		local percentage = math.clamp((mousePos - sliderPos) / sliderWidth, 0, 1)
		
		SliderButton3.Position = UDim2.new(percentage, -8, 0.5, -8)
		-- Регулировка от 16 (дефолт) до 200 скорости:
		currentWalkSpeed = math.floor(16 + (percentage * 184))
		SliderLabel3.Text = string.format("Скорость бега: %d", currentWalkSpeed)
	end
end)

-- ==========================================
-- СОЗДАНИЕ ПОЛЯ ВВОДА ДЛЯ МЕГА-АРГУМЕНТА
-- ==========================================
local InputLabel = Instance.new("TextLabel")
InputLabel.Size = UDim2.new(0, 120, 0, 30)
InputLabel.Position = UDim2.new(0, 15, 0, 630)
InputLabel.BackgroundTransparency = 1
InputLabel.Text = "Множитель закупа:"
InputLabel.TextColor3 = Color3.fromRGB(230, 230, 230)
InputLabel.TextSize = 14
InputLabel.Font = Enum.Font.SourceSansBold
InputLabel.TextXAlignment = Enum.TextXAlignment.Left
InputLabel.Parent = Frame

local TextBox = Instance.new("TextBox")
TextBox.Size = UDim2.new(0, 80, 0, 30)
TextBox.Position = UDim2.new(0, 145, 0, 630)
TextBox.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
TextBox.BorderSizePixel = 0
TextBox.Text = "5" -- По умолчанию стоит 5 уровней
TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
TextBox.TextSize = 14
TextBox.Font = Enum.Font.SourceSansBold
TextBox.Parent = Frame

local TextBoxCorner = Instance.new("UICorner")
TextBoxCorner.CornerRadius = UDim.new(0, 6)
TextBoxCorner.Parent = TextBox

-- Логика обновления аргумента при вводе текста
TextBox.FocusLost:Connect(function(enterPressed)
	local num = tonumber(TextBox.Text)
	if num and num > 0 then
		currentUpgradeAmount = math.floor(num)
		print("[GUI] Аргумент закупа успешно изменен на: " .. currentUpgradeAmount)
	else
		TextBox.Text = "1"
		currentUpgradeAmount = 1
		print("[GUI] Неверный ввод. Значение сброшено на 1.")
	end
end)

local function findUpgradeRemote(folder)
	if not folder then return nil end
	local found = folder:FindFirstChild("Upgrade", true)
	if found and found:IsA("RemoteFunction") then return found end
	return nil
end

local function runSpamRoutine(remoteKey, folderNamesTable)
	task.spawn(function()
		while true do
			if States[remoteKey] and myTycoon and myTycoon:FindFirstChild("Purchases") then
				local purchases = myTycoon.Purchases
				local folder = nil
				for _, name in ipairs(folderNamesTable) do
					folder = purchases:FindFirstChild(name)
					if folder then break end
				end
				local remote = findUpgradeRemote(folder)
				if remote then 
					pcall(function() 
						-- Шлем упакованное число, которое введено в поле ввода прямо сейчас
						remote:InvokeServer(unpack({currentUpgradeAmount})) 
					end) 
				end
			end
			task.wait(currentDelay)
		end
	end)
end

runSpamRoutine("Stand", {"Lemon Stand"})
runSpamRoutine("Dash", {"LemonDash", "Lemon Dash"})
runSpamRoutine("Depot", {"Lemon Depot"})
runSpamRoutine("Trading", {"Lemon Trading"})
runSpamRoutine("Labs", {"Lemon Labs"})
runSpamRoutine("Robotics", {"Lemon Robotics"})

task.spawn(function()
	while true do
		if States.Trees then
			local character = player.Character
			local rootPart = character and character:FindFirstChild("HumanoidRootPart")
			
			if rootPart then
				for _, obj in ipairs(workspace:GetDescendants()) do
					if not States.Trees then break end
					
					if obj.Name == "LemonTree" and obj:IsA("Model") then
						local centerCFrame, boxSize = obj:GetBoundingBox()
						local targetCFrame = centerCFrame * CFrame.new(0, -2, 0)
						
						rootPart.CFrame = targetCFrame
						task.wait(0.12)
						
						local loopCount = 0
						local treeCleared = false
						local safetyTimeout = os.clock()
						
						while not treeCleared and States.Trees and (os.clock() - safetyTimeout < 2.5) do
							loopCount = loopCount + 1
							local activeFruitsOnTree = 0
							
							for _, subObj in ipairs(obj:GetDescendants()) do
								if subObj.Name == "ClickPart" and subObj:IsA("BasePart") then
									local detector = subObj:FindFirstChildOfClass("ClickDetector")
									if detector and subObj.Size.Magnitude > 1 and subObj.Parent then
										activeFruitsOnTree = activeFruitsOnTree + 1
										task.spawn(function()
											if fireclickdetector then fireclickdetector(detector) else detector:FireClickDetector(player) end
										end)
									end
								end
							end
							
							if activeFruitsOnTree == 0 and loopCount >= 4 then
								treeCleared = true
							else
								task.wait(0.08)
							end
						end
						task.wait(0.1)
					end
				end
			end
		end
		task.wait(1)
	end
end)

task.spawn(function()
	while true do
		if not myTycoon or not myTycoon:FindFirstChild("Purchases") then myTycoon = findMyTycoon() end
		task.wait(1)
	end
end)
-- ==========================================
-- ПОТОКОВЫЙ АВТОВЫКУП КНОПОК БАЗЫ
-- ==========================================
task.spawn(function()
	while true do
		if States.Autobuy and myTycoon and myTycoon:FindFirstChild("Purchases") then
			for _, obj in ipairs(myTycoon.Purchases:GetDescendants()) do
				if not States.Autobuy then break end
				
				if obj.Name == "Purchase" and obj:IsA("RemoteFunction") then
					task.spawn(function()
						pcall(function()
							obj:InvokeServer(unpack({ false }))
						end)
					end)
				end
			end
		end
		-- Берём задержку со второго слайдера динамически!
		task.wait(currentAutobuyDelay) 
	end
end)
-- 1. ЛОГИКА SPEEDHACK
-- ==========================================
-- ИСПРАВЛЕННАЯ ЛОГИКА SPEEDHACK (ОБХОД ЗАЩИТЫ)
-- ==========================================
game:GetService("RunService").PreRender:Connect(function()
	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if humanoid then
		if States.Speedhack then
			-- Насильно перезаписываем скорость каждый микрокадр игры
			humanoid.WalkSpeed = currentWalkSpeed
		else
			-- Сброс на дефолт при выключении (только если скорость сейчас изменена)
			if humanoid.WalkSpeed ~= 16 and humanoid.WalkSpeed == currentWalkSpeed then
				humanoid.WalkSpeed = 16
			end
		end
	end
end)

-- 2. ЛОГИКА INFINITE JUMP
UserInputService.JumpRequest:Connect(function()
	if States.InfJump then
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end
end)

-- 3. ЛОГИКА NOCLIP
game:GetService("RunService").Stepped:Connect(function()
	if States.NoClip then
		local character = player.Character
		if character then
			for _, part in ipairs(character:GetChildren()) do
				if part:IsA("BasePart") then
					part.CanCollide = false
				end
			end
		end
	end
end)
-- ==========================================
-- ЛОГИКА ТЕЛЕПОРТА В ЛАБИРИНТ И ОБРАТНО
-- ==========================================
-- ==========================================
-- ОДНОРАЗОВАЯ ЛОГИКА КНОПКИ "СОБРАТЬ НАГРАДЫ"
-- ==========================================
-- ==========================================
-- ОДНОРАЗОВАЯ ЛОГИКА КНОПКИ "СОБРАТЬ НАГРАДЫ" (ИСПРАВЛЕНО)
-- ==========================================
local isTeleporting = false

MazeTpBtn.MouseButton1Click:Connect(function()
	if isTeleporting then return end 
	
	local character = player.Character
	local rootPart = character and character:FindFirstChild("HumanoidRootPart")
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	local targetDestination = workspace:WaitForChild("Map"):WaitForChild("Sewer"):WaitForChild("Build"):WaitForChild("MazeEnd")
	
	if rootPart and humanoid and targetDestination then
		isTeleporting = true
		
		MazeTpBtn.Text = "Телепортация..."
		MazeTpBtn.BackgroundColor3 = Color3.fromRGB(40, 140, 180)
		
		-- 1. Запоминаем точку на базе
		local originalCFrame = rootPart.CFrame
		
		-- 2. Получаем координаты модели через GetPivot()
		local destinationCFrame = targetDestination:GetPivot()
		
		-- Переносимся в лабиринт (приподнимаем на +3 блока повыше)
		rootPart.CFrame = destinationCFrame + Vector3.new(0, 3, 0)
		task.wait(0.12)
		
		-- 3. Прыгаем
		humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
		
		-- 4. Ждем 1 секунду в лабиринте
		task.wait(1)
		
		-- 5. Возвращаемся на базу
		rootPart.CFrame = originalCFrame
		task.wait(0.1)
		
		MazeTpBtn.Text = "Собрать награды"
		MazeTpBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
		isTeleporting = false
	else
		MazeTpBtn.Text = "Ошибка прогрузки!"
		task.wait(1)
		MazeTpBtn.Text = "Собрать награды"
	end
end)

