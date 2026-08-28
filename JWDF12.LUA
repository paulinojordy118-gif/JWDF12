--// JW SYSTEM - SNIPER DEFINITIVO
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local TextChatService = game:GetService("TextChatService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local TeleportService = game:GetService("TeleportService")

local player = Players.LocalPlayer
while not player do
	task.wait(0.1)
	player = Players.LocalPlayer
end

local playerGui = player:WaitForChild("PlayerGui", 5)
if not playerGui then return end

if playerGui:FindFirstChild("JWSystem") then
	playerGui.JWSystem:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "JWSystem"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.Parent = playerGui

local _trapKeyAlpha = "JW_Token_2026_Beta"
local _trapKeyBeta = "AdminBypass_v1"
local _trapKeyGamma = "Cfg_Test_SecretKey99"

local sniperActivo = false
local autoSubmitActivo = false
local riddleSolverActivo = false
local retypeInvalidActivo = false
local partesTotales = 3 
local parteActual = 0
local codigoAcumulado = ""
local _capturedParts = {}
local _seen = {}
local isExecuting = false
local intentosRestantes = 3
local autorizado = false

local Net = ReplicatedStorage:WaitForChild("Packages", 5) and ReplicatedStorage.Packages:FindFirstChild("Net")
local getupvalues = (debug and debug.getupvalues) or getupvalues
local getconns = getconnections or (debug and debug.getconnections)
local setupv = (debug and debug.setupvalue) or setupvalue
local setclip = setclipboard or toclipboard or syn_io_clipboard or (Clipboard and Clipboard.set)
local REDEEM_GUID = "7d14a912-1040-4867-b005-98838eb9acc4"
local RedeemRemote

function iniciarIntroJW()
	local background = Instance.new("Frame")
	background.Size = UDim2.fromScale(1, 1)
	background.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
	background.BorderSizePixel = 0
	background.Parent = gui

	local container = Instance.new("Frame")
	container.AnchorPoint = Vector2.new(0.5, 0.5)
	container.Position = UDim2.fromScale(0.5, 0.43)
	container.Size = UDim2.fromScale(0.8, 0.4)
	container.BackgroundTransparency = 1
	container.Parent = background

	local J = Instance.new("TextLabel")
	J.AnchorPoint = Vector2.new(0.5, 0.5)
	J.Position = UDim2.fromScale(-0.15, 0.5)
	J.Size = UDim2.fromScale(0.25, 0.7)
	J.BackgroundTransparency = 1
	J.Text = "J"
	J.TextColor3 = Color3.fromRGB(12, 12, 12)
	J.TextStrokeColor3 = Color3.fromRGB(100, 100, 100)
	J.TextStrokeTransparency = 0
	J.Font = Enum.Font.GothamBlack
	J.TextScaled = true
	J.Parent = container

	local stars = Instance.new("TextLabel")
	stars.AnchorPoint = Vector2.new(0.5, 0.5)
	stars.Position = UDim2.fromScale(-0.15, 0.5)
	stars.Size = UDim2.fromScale(0.25, 0.7)
	stars.BackgroundTransparency = 1
	stars.Text = "✦  ✧\n  ✦\n✧    ✦"
	stars.TextColor3 = Color3.fromRGB(235, 235, 235)
	stars.Font = Enum.Font.GothamBold
	stars.TextScaled = true
	stars.ZIndex = 2
	stars.Parent = container

	local W = Instance.new("TextLabel")
	W.AnchorPoint = Vector2.new(0.5, 0.5)
	W.Position = UDim2.fromScale(1.15, 0.5)
	W.Size = UDim2.fromScale(0.3, 0.7)
	W.BackgroundTransparency = 1
	W.Text = "W"
	W.TextColor3 = Color3.fromRGB(255, 70, 10)
	W.TextStrokeColor3 = Color3.fromRGB(130, 20, 0)
	W.TextStrokeTransparency = 0
	W.Font = Enum.Font.GothamBlack
	W.TextScaled = true
	W.Parent = container

	local lava = Instance.new("TextLabel")
	lava.AnchorPoint = Vector2.new(0.5, 0.5)
	lava.Position = UDim2.fromScale(1.15, 0.5)
	lava.Size = UDim2.fromScale(0.3, 0.7)
	lava.BackgroundTransparency = 1
	lava.Text = "≈ ≈ ≈"
	lava.TextColor3 = Color3.fromRGB(255, 180, 20)
	lava.Font = Enum.Font.GothamBlack
	lava.TextScaled = true
	lava.ZIndex = 2
	lava.Parent = container

	local welcome = Instance.new("TextLabel")
	welcome.AnchorPoint = Vector2.new(0.5, 0.5)
	welcome.Position = UDim2.fromScale(0.5, 0.78)
	welcome.Size = UDim2.fromScale(0.8, 0.08)
	welcome.BackgroundTransparency = 1
	welcome.Text = "Bienvenido a JW"
	welcome.TextColor3 = Color3.fromRGB(235, 235, 235)
	welcome.TextTransparency = 1
	welcome.Font = Enum.Font.GothamMedium
	welcome.TextScaled = true
	welcome.Parent = background

	local loading = Instance.new("TextLabel")
	loading.AnchorPoint = Vector2.new(0.5, 0.5)
	loading.Position = UDim2.fromScale(0.5, 0.5)
	loading.Size = UDim2.fromScale(0.5, 0.1)
	loading.BackgroundTransparency = 1
	loading.Text = "LOADING..."
	loading.TextColor3 = Color3.fromRGB(235, 235, 235)
	loading.TextTransparency = 1
	loading.Font = Enum.Font.GothamBold
	loading.TextScaled = true
	loading.Parent = background

	local introInfo = TweenInfo.new(1.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	TweenService:Create(J, introInfo, {Position = UDim2.fromScale(0.43, 0.5)}):Play()
	TweenService:Create(stars, introInfo, {Position = UDim2.fromScale(0.43, 0.5)}):Play()
	TweenService:Create(W, introInfo, {Position = UDim2.fromScale(0.57, 0.5)}):Play()
	TweenService:Create(lava, introInfo, {Position = UDim2.fromScale(0.57, 0.5)}):Play()

	task.wait(1.5)
	local originalSize = container.Size
	local pulse = TweenService:Create(container, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.fromScale(0.84, 0.42)})
	pulse:Play()
	pulse.Completed:Wait()
	TweenService:Create(container, TweenInfo.new(0.15, Enum.EasingStyle.Quad), {Size = originalSize}):Play()
	task.wait(0.25)
	TweenService:Create(welcome, TweenInfo.new(0.7, Enum.EasingStyle.Quad), {TextTransparency = 0}):Play()
	task.wait(2)

	local disappearInfo = TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	for _, obj in ipairs({J, W, stars, lava, welcome}) do
		TweenService:Create(obj, disappearInfo, {TextTransparency = 1}):Play()
	end

	task.wait(0.65)
	container.Visible = false
	welcome.Visible = false
	loading.Visible = true
	TweenService:Create(loading, TweenInfo.new(0.45, Enum.EasingStyle.Quad), {TextTransparency = 0}):Play()
	task.wait(1.5)
	TweenService:Create(loading, TweenInfo.new(0.45, Enum.EasingStyle.Quad), {TextTransparency = 1}):Play()
	task.wait(0.5)
	TweenService:Create(background, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
	task.wait(0.5)
	background:Destroy()
	
	mostrarPantallaKey()
end

function mostrarPantallaKey()
	local loginBackground = Instance.new("Frame")
	loginBackground.Size = UDim2.fromScale(1, 1)
	loginBackground.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
	loginBackground.BackgroundTransparency = 0.3
	loginBackground.BorderSizePixel = 0
	loginBackground.Parent = gui

	local loginContainer = Instance.new("Frame")
	loginContainer.AnchorPoint = Vector2.new(0.5, 0.5)
	loginContainer.Position = UDim2.fromScale(0.5, 0.5)
	loginContainer.Size = UDim2.fromOffset(280, 190)
	loginContainer.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
	loginContainer.BorderSizePixel = 0
	loginContainer.Parent = loginBackground

	local loginCorner = Instance.new("UICorner")
	loginCorner.CornerRadius = UDim.new(0, 12)
	loginCorner.Parent = loginContainer

	local loginStroke = Instance.new("UIStroke")
	loginStroke.Color = Color3.fromRGB(255, 50, 50)
	loginStroke.Thickness = 2
	loginStroke.Parent = loginContainer

	local loginTitle = Instance.new("TextLabel")
	loginTitle.Position = UDim2.new(0, 0, 0, 18)
	loginTitle.Size = UDim2.new(1, 0, 0, 25)
	loginTitle.BackgroundTransparency = 1
	loginTitle.Text = "JW SYSTEM - ACCESO"
	loginTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
	loginTitle.Font = Enum.Font.GothamBold
	loginTitle.TextSize = 14
	loginTitle.Parent = loginContainer

	local intentosLabel = Instance.new("TextLabel")
	intentosLabel.Position = UDim2.new(0, 0, 0, 45)
	intentosLabel.Size = UDim2.new(1, 0, 0, 20)
	intentosLabel.BackgroundTransparency = 1
	intentosLabel.Text = "Intentos restantes: 3"
	intentosLabel.TextColor3 = Color3.fromRGB(220, 100, 100)
	intentosLabel.Font = Enum.Font.GothamMedium
	intentosLabel.TextSize = 11
	intentosLabel.Parent = loginContainer

	local textBoxKey = Instance.new("TextBox")
	textBoxKey.Position = UDim2.new(0.1, 0, 0, 80)
	textBoxKey.Size = UDim2.new(0.8, 0, 0, 35)
	textBoxKey.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
	textBoxKey.TextColor3 = Color3.fromRGB(255, 255, 255)
	textBoxKey.PlaceholderText = "Introduce la Key..."
	textBoxKey.PlaceholderColor3 = Color3.fromRGB(100, 100, 100)
	textBoxKey.Text = ""
	textBoxKey.Font = Enum.Font.Code
	textBoxKey.TextSize = 12
	textBoxKey.ClearTextOnFocus = false
	textBoxKey.Parent = loginContainer

	local tbCorner = Instance.new("UICorner")
	tbCorner.CornerRadius = UDim.new(0, 6)
	tbCorner.Parent = textBoxKey

	local submitKeyBtn = Instance.new("TextButton")
	submitKeyBtn.Position = UDim2.new(0.1, 0, 0, 130)
	submitKeyBtn.Size = UDim2.new(0.8, 0, 0, 36)
	submitKeyBtn.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
	submitKeyBtn.Text = "VERIFICAR"
	submitKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	submitKeyBtn.Font = Enum.Font.GothamBold
	submitKeyBtn.TextSize = 12
	submitKeyBtn.Parent = loginContainer

	local skCorner = Instance.new("UICorner")
	skCorner.CornerRadius = UDim.new(0, 6)
	skCorner.Parent = submitKeyBtn

	local function verificarClave()
		if autorizado then return end
		local input = textBoxKey.Text
		
		if input == "Cfg_7fK29mQ4xL8pN6vR3tZ1" then
			autorizado = true
			loginBackground:Destroy()
			mostrarPanelPrincipal()
		else
			intentosRestantes = intentosRestantes - 1
			intentosLabel.Text = "Intentos restantes: " .. tostring(intentosRestantes)
			textBoxKey.Text = ""
			
			if intentosRestantes <= 0 then
				submitKeyBtn.Active = false
				textBoxKey.Active = false
				intentosLabel.Text = "¡Acceso bloqueado!"
				task.wait(1.5)
				player:Kick("JW System: Demasiados intentos fallidos.")
			end
		end
	end

	submitKeyBtn.MouseButton1Click:Connect(verificarClave)
	textBoxKey.FocusLost:Connect(function(enterPressed)
		if enterPressed then verificarClave() end
	end)
end

function mostrarPanelPrincipal()
	local mainFrame = Instance.new("Frame")
	mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	mainFrame.Position = UDim2.fromScale(0.5, 0.5)
	mainFrame.Size = UDim2.fromOffset(280, 400)
	mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
	mainFrame.BorderSizePixel = 0
	mainFrame.BackgroundTransparency = 0.1
	mainFrame.Parent = gui

	local mainCorner = Instance.new("UICorner")
	mainCorner.CornerRadius = UDim.new(0, 10)
	mainCorner.Parent = mainFrame

	local topBar = Instance.new("Frame")
	topBar.Size = UDim2.new(1, 0, 0, 35)
	topBar.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
	topBar.BorderSizePixel = 0
	topBar.Parent = mainFrame

	local dragging, dragInput, dragStart, startPos
	topBar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = mainFrame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)

	topBar.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)

	local topCorner = Instance.new("UICorner")
	topCorner.CornerRadius = UDim.new(0, 10)
	topCorner.Parent = topBar

	local titleLabel = Instance.new("TextLabel")
	titleLabel.Position = UDim2.new(0, 12, 0, 0)
	titleLabel.Size = UDim2.new(0.7, 0, 1, 0)
	titleLabel.BackgroundTransparency = 1
	titleLabel.Text = "JW SYSTEM"
	titleLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
	titleLabel.Font = Enum.Font.GothamBold
	titleLabel.TextSize = 13
	titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	titleLabel.Parent = topBar

	local mainToggleBtn = Instance.new("TextButton")
	mainToggleBtn.AnchorPoint = Vector2.new(1, 0.5)
	mainToggleBtn.Position = UDim2.new(0.95, 0, 0.5, 0)
	mainToggleBtn.Size = UDim2.fromOffset(36, 18)
	mainToggleBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
	mainToggleBtn.Text = ""
	mainToggleBtn.Parent = topBar

	local mtCorner = Instance.new("UICorner")
	mtCorner.CornerRadius = UDim.new(1, 0)
	mtCorner.Parent = mainToggleBtn

	local mtCircle = Instance.new("Frame")
	mtCircle.AnchorPoint = Vector2.new(0, 0.5)
	mtCircle.Position = UDim2.new(0, 2, 0.5, 0)
	mtCircle.Size = UDim2.fromOffset(14, 14)
	mtCircle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	mtCircle.Parent = mainToggleBtn

	local mtcCorner = Instance.new("UICorner")
	mtcCorner.CornerRadius = UDim.new(1, 0)
	mtcCorner.Parent = mtCircle

	local optionsContainer = Instance.new("ScrollingFrame")
	optionsContainer.Position = UDim2.new(0, 10, 0, 45)
	optionsContainer.Size = UDim2.new(1, -20, 1, -55)
	optionsContainer.BackgroundTransparency = 1
	optionsContainer.BorderSizePixel = 0
	optionsContainer.CanvasSize = UDim2.new(0, 0, 0, 360)
	optionsContainer.ScrollBarThickness = 3
	optionsContainer.Parent = mainFrame

	local consoleLog = Instance.new("TextLabel")
	consoleLog.Position = UDim2.new(0, 0, 0, 258)
	consoleLog.Size = UDim2.new(1, 0, 0, 75)
	consoleLog.BackgroundTransparency = 1
	consoleLog.Text = "[Estado] Esperando fragmentos...\nProgreso: 0 / 3\nCódigo: [Vacío]"
	consoleLog.TextColor3 = Color3.fromRGB(100, 220, 255)
	consoleLog.Font = Enum.Font.Code
	consoleLog.TextSize = 10
	consoleLog.TextXAlignment = Enum.TextXAlignment.Left
	consoleLog.TextYAlignment = Enum.TextYAlignment.Top
	consoleLog.TextWrapped = true
	consoleLog.Parent = optionsContainer

	local function createToggle(nameText, posY, callback)
		local bg = Instance.new("Frame")
		bg.Position = UDim2.new(0, 0, 0, posY)
		bg.Size = UDim2.new(1, 0, 0, 36)
		bg.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
		bg.Parent = optionsContainer
		
		local bgCorner = Instance.new("UICorner")
		bgCorner.CornerRadius = UDim.new(0, 6)
		bgCorner.Parent = bg
		
		local label = Instance.new("TextLabel")
		label.Position = UDim2.new(0, 10, 0, 0)
		label.Size = UDim2.new(0.65, 0, 1, 0)
		label.BackgroundTransparency = 1
		label.Text = nameText
		label.TextColor3 = Color3.fromRGB(210, 210, 210)
		label.Font = Enum.Font.GothamMedium
		label.TextSize = 12
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.Parent = bg
		
		local btn = Instance.new("TextButton")
		btn.AnchorPoint = Vector2.new(1, 0.5)
		btn.Position = UDim2.new(0.95, 0, 0.5, 0)
		btn.Size = UDim2.fromOffset(36, 18)
		btn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
		btn.Text = ""
		btn.Parent = bg
		
		local bCorner = Instance.new("UICorner")
		bCorner.CornerRadius = UDim.new(1, 0)
		bCorner.Parent = btn
		
		local circle = Instance.new("Frame")
		circle.AnchorPoint = Vector2.new(0, 0.5)
		circle.Position = UDim2.new(0, 2, 0.5, 0)
		circle.Size = UDim2.fromOffset(14, 14)
		circle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		circle.Parent = btn
		
		local cCorner = Instance.new("UICorner")
		cCorner.CornerRadius = UDim.new(1, 0)
		cCorner.Parent = circle
		
		local active = false
		btn.MouseButton1Click:Connect(function()
			active = not active
			if active then
				TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(50, 200, 50)}):Play()
				TweenService:Create(circle, TweenInfo.new(0.2), {Position = UDim2.new(1, -16, 0.5, 0)}):Play()
			else
				TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(200, 50, 50)}):Play()
				TweenService:Create(circle, TweenInfo.new(0.2), {Position = UDim2.new(0, 2, 0.5, 0)}):Play()
			end
			if callback then callback(active) end
		end)
	end

	local function createCounter(nameText, posY, callback)
		local bg = Instance.new("Frame")
		bg.Position = UDim2.new(0, 0, 0, posY)
		bg.Size = UDim2.new(1, 0, 0, 36)
		bg.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
		bg.Parent = optionsContainer
		
		local bgCorner = Instance.new("UICorner")
		bgCorner.CornerRadius = UDim.new(0, 6)
		bgCorner.Parent = bg
		
		local label = Instance.new("TextLabel")
		label.Position = UDim2.new(0, 10, 0, 0)
		label.Size = UDim2.new(0.5, 0, 1, 0)
		label.BackgroundTransparency = 1
		label.Text = nameText
		label.TextColor3 = Color3.fromRGB(210, 210, 210)
		label.Font = Enum.Font.GothamMedium
		label.TextSize = 12
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.Parent = bg
		
		local val = 3
		local minusBtn = Instance.new("TextButton")
		minusBtn.AnchorPoint = Vector2.new(1, 0.5)
		minusBtn.Position = UDim2.new(0.72, 0, 0.5, 0)
		minusBtn.Size = UDim2.fromOffset(22, 22)
		minusBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
		minusBtn.Text = "-"
		minusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		minusBtn.Font = Enum.Font.GothamBold
		minusBtn.TextSize = 12
		minusBtn.Parent = bg
		
		local mCorner = Instance.new("UICorner")
		mCorner.CornerRadius = UDim.new(0, 4)
		mCorner.Parent = minusBtn
		
		local valLabel = Instance.new("TextLabel")
		valLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		valLabel.Position = UDim2.new(0.81, 0, 0.5, 0)
		valLabel.Size = UDim2.fromOffset(25, 22)
		valLabel.BackgroundTransparency = 1
		valLabel.Text = tostring(val)
		valLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		valLabel.Font = Enum.Font.GothamBold
		valLabel.TextSize = 12
		valLabel.Parent = bg
		
		local plusBtn = Instance.new("TextButton")
		plusBtn.AnchorPoint = Vector2.new(0, 0.5)
		plusBtn.Position = UDim2.new(0.9, 0, 0.5, 0)
		plusBtn.Size = UDim2.fromOffset(22, 22)
		plusBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
		plusBtn.Text = "+"
		plusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		plusBtn.Font = Enum.Font.GothamBold
		plusBtn.TextSize = 12
		plusBtn.Parent = bg
		
		local pCorner = Instance.new("UICorner")
		pCorner.CornerRadius = UDim.new(0, 4)
		pCorner.Parent = plusBtn
		
		minusBtn.MouseButton1Click:Connect(function()
			if val > 1 then
				val = val - 1
				valLabel.Text = tostring(val)
				if callback then callback(val) end
			end
		end)
		
		plusBtn.MouseButton1Click:Connect(function()
			val = val + 1
			valLabel.Text = tostring(val)
			if callback then callback(val) end
		end)
	end

	createToggle("Auto submit", 0, function(state) autoSubmitActivo = state end)
	createToggle("Riddle solver", 44, function(state) riddleSolverActivo = state end)
	createCounter("Submit after msgs", 88, function(num) partesTotales = num end)
	createToggle("Retype invalid", 132, function(state) retypeInvalidActivo = state end)

	local resetBtnBg = Instance.new("Frame")
	resetBtnBg.Position = UDim2.new(0, 0, 0, 176)
	resetBtnBg.Size = UDim2.new(1, 0, 0, 32)
	resetBtnBg.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	resetBtnBg.Parent = optionsContainer

	local rbCorner = Instance.new("UICorner")
	rbCorner.CornerRadius = UDim.new(0, 6)
	rbCorner.Parent = resetBtnBg

	local resetTriggerBtn = Instance.new("TextButton")
	resetTriggerBtn.Size = UDim2.fromScale(1, 1)
	resetTriggerBtn.BackgroundTransparency = 1
	resetTriggerBtn.Text = "Restablecer Progreso (0/3)"
	resetTriggerBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
	resetTriggerBtn.Font = Enum.Font.GothamBold
	resetTriggerBtn.TextSize = 11
	resetTriggerBtn.Parent = resetBtnBg

	local rejoinBtnBg = Instance.new("Frame")
	rejoinBtnBg.Position = UDim2.new(0, 0, 0, 214)
	rejoinBtnBg.Size = UDim2.new(1, 0, 0, 32)
	rejoinBtnBg.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	rejoinBtnBg.Parent = optionsContainer

	local rjCorner = Instance.new("UICorner")
	rjCorner.CornerRadius = UDim.new(0, 6)
	rjCorner.Parent = rejoinBtnBg

	local rejoinTriggerBtn = Instance.new("TextButton")
	rejoinTriggerBtn.Size = UDim2.fromScale(1, 1)
	rejoinTriggerBtn.BackgroundTransparency = 1
	rejoinTriggerBtn.Text = "Rejoin (Reiniciar Servidor)"
	rejoinTriggerBtn.TextColor3 = Color3.fromRGB(100, 200, 255)
	rejoinTriggerBtn.Font = Enum.Font.GothamBold
	rejoinTriggerBtn.TextSize = 11
	rejoinTriggerBtn.Parent = rejoinBtnBg

	rejoinTriggerBtn.MouseButton1Click:Connect(function()
		consoleLog.Text = "[Estado] Reiniciando servidor..."
		pcall(function()
			TeleportService:Teleport(game.PlaceId, player)
		end)
	end)

	local function aceCodeBox()
		local guiCodes = playerGui:FindFirstChild("Codes") or playerGui:FindFirstChild("CodeGui")
		if guiCodes then
			for _, obj in ipairs(guiCodes:GetDescendants()) do
				if obj:IsA("TextBox") then return obj end
			end
		end
		for _, obj in ipairs(playerGui:GetDescendants()) do
			if obj:IsA("TextBox") and not obj:IsDescendantOf(gui) and obj.Name:lower():find("code") then
				return obj
			end
		end
		for _, obj in ipairs(playerGui:GetDescendants()) do
			if obj:IsA("TextBox") and not obj:IsDescendantOf(gui) and obj.Parent.Name:lower():find("chat") == nil then
				return obj
			end
		end
		return nil
	end

	resetTriggerBtn.MouseButton1Click:Connect(function()
		_capturedParts = {}
		parteActual = 0
		codigoAcumulado = ""
		isExecuting = false
		local box = aceCodeBox()
		if box then box.Text = "" end
		
		if sniperActivo then
			consoleLog.Text = string.format("[Estado] RESTABLECIDO\nProgreso: 0 / %d\nCódigo: [Vacío]", partesTotales)
		else
			consoleLog.Text = "[Estado] APAGADO (Restablecido)"
		end
	end)

	mainToggleBtn.MouseButton1Click:Connect(function()
		sniperActivo = not sniperActivo
		if sniperActivo then
			TweenService:Create(mainToggleBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(50, 200, 50)}):Play()
			TweenService:Create(mtCircle, TweenInfo.new(0.2), {Position = UDim2.new(1, -16, 0.5, 0)}):Play()
			consoleLog.Text = string.format("[Estado] ACTIVO\nProgreso: %d / %d\nCódigo: %s", parteActual, partesTotales, codigoAcumulado ~= "" and codigoAcumulado or "[Vacío]")
		else
			TweenService:Create(mainToggleBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(200, 50, 50)}):Play()
			TweenService:Create(mtCircle, TweenInfo.new(0.2), {Position = UDim2.new(0, 2, 0.5, 0)}):Play()
			consoleLog.Text = "[Estado] APAGADO"
		end
	end)

	mainFrame.Size = UDim2.fromOffset(0, 0)
	mainFrame.BackgroundTransparency = 1
	TweenService:Create(mainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Size = UDim2.fromOffset(280, 400),
		BackgroundTransparency = 0.1
	}):Play()
end

local function resolveAceRedeemRemote()
	if RedeemRemote and RedeemRemote.Parent then return RedeemRemote end
	if not Net then return nil end
	local ok, api = pcall(require, Net)
	if ok and type(api) == "table" then
		local rok, rf = pcall(function() return api:RemoteFunction(REDEEM_GUID) end)
		if rok and typeof(rf) == "Instance" then RedeemRemote = rf end
	end
	return RedeemRemote
end

local function killAceDebounce(fn)
	if not (fn and setupv and getupvalues) then return end
	local ok, ups = pcall(getupvalues, fn)
	if ok and type(ups) == "table" then
		for i, v in pairs(ups) do if type(v) == "boolean" then pcall(setupv, fn, i, false) end end
	end
end

local function aceRedeemViaBox(code)
	if not getconns then return false, "no getconnections" end
	local box = playerGui:FindFirstChild("Codes") and playerGui.Codes:FindFirstChildOfClass("TextBox")
	if not box then 
		for _, obj in ipairs(playerGui:GetDescendants()) do
			if obj:IsA("TextBox") and not obj:IsDescendantOf(gui) then box = obj break end
		end
	end
	if not box then return false, "no codebox" end
	local ok, conns = pcall(getconns, box.FocusLost)
	if not ok or type(conns) ~= "table" or #conns == 0 then return false, "no connection" end
	local fired = false
	for _, c in ipairs(conns) do
		local fn; pcall(function() fn = c.Function end)
		killAceDebounce(fn)
		box.Text = code
		box.Active = true
		box.Selectable = true
		local fok = pcall(function() if c.Enabled ~= false then c:Fire(true) end end)
		fired = fired or fok
	end
	return fired, fired and "sent" or "fire failed"
end

local function aceRedeemViaRemote(code)
	local rf = resolveAceRedeemRemote()
	if not rf then return false, "no remote" end
	local ok, result = pcall(function() return rf:InvokeServer(code) end)
	if not ok then return false, tostring(result) end
	return true, result
end

local function aceRedeem(code)
	local ok, res = aceRedeemViaBox(code)
	if ok then return true, res end
	return aceRedeemViaRemote(code)
end

local function enviarAlJuego(codigoFinal)
	if not sniperActivo or isExecuting then return end
	if not codigoFinal or codigoFinal == "" then return end
	
	isExecuting = true
	if not autoSubmitActivo then 
		isExecuting = false
		return 
	end

	task.spawn(function()
		task.wait(0.1)
		local box = playerGui:FindFirstChild("Codes") and playerGui.Codes:FindFirstChildOfClass("TextBox")
		if box then box.Text = codigoFinal end
		aceRedeem(codigoFinal)
		task.wait(0.5)
		isExecuting = false
	end)
end

local function procesarFragmentoTexto(fragmento)
	if not sniperActivo or not fragmento or fragmento == "" then return end

	table.insert(_capturedParts, fragmento)
	parteActual = #_capturedParts
	codigoAcumulado = table.concat(_capturedParts)

	if setclip then
		pcall(function() setclip(codigoAcumulado) end)
	end

	local box = playerGui:FindFirstChild("Codes") and playerGui.Codes:FindFirstChildOfClass("TextBox")
	if box then box.Text = codigoAcumulado end

	if parteActual >= partesTotales then
		local codigoFinalCopia = codigoAcumulado
		_capturedParts = {}
		parteActual = 0
		codigoAcumulado = ""
		enviarAlJuego(codigoFinalCopia)
	end
end

local function esFragmentoValido(texto)
	if #texto > 25 or #texto < 1 then return false end 
	if texto:find(" ") then return false end 
	local lower = texto:lower()
	if lower == "hola" or lower == "gg" or lower == "pvp" or lower == "trade" or lower == "yes" or lower == "no" or lower == "code" or lower == "is" or lower == "hello" then
		return false
	end
	return true
end

local ACE_POSITIONS = { Top = true, Bottom = true, Center = true, Middle = true, Left = true, Right = true }
local function isAceAnnouncement(...)
	local args = table.pack(...)
	if args.n == 0 or typeof(args[1]) ~= "string" then return false end
	for index = 2, args.n do
		local value = args[index]
		if typeof(value) == "string" and (value:find("Sounds%.") or value:find("rbxassetid") or ACE_POSITIONS[value]) then
			return true
		end
	end
	return false
end

local function aceStripRich(text)
	if type(text) ~= "string" then return tostring(text) end
	return (text:gsub("<[^>]->", ""))
end

local function aceTokenize(text)
	local words = {}
	for word in text:gmatch("[%w_]+") do
		words[#words + 1] = word
	end
	return words
end

task.spawn(function()
	pcall(function()
		TextChatService.MessageReceived:Connect(function(textChatMessage)
			if sniperActivo and textChatMessage and textChatMessage.Text then
				local limpio = aceStripRich(textChatMessage.Text):match("^%s*(.-)%s*$")
				if esFragmentoValido(limpio) then
					procesarFragmentoTexto(limpio)
				end
			end
		end)
	end)
end)

iniciarIntroJW()
