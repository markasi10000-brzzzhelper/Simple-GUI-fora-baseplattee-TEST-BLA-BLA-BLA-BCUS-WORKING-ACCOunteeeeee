local Library = {}
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

-- 🌙 Theme
local Theme = {
    Bg = Color3.fromRGB(15,15,15),
    Card = Color3.fromRGB(25,25,25),
    Accent = Color3.fromRGB(0,170,255),
    Text = Color3.fromRGB(255,255,255),
    SubText = Color3.fromRGB(150,150,150)
}

-- 🪟 Create Window
function Library:CreateWindow(title)
    local ScreenGui = Instance.new("ScreenGui", game.CoreGui)

    local Main = Instance.new("Frame", ScreenGui)
    Main.Size = UDim2.new(0, 520, 0, 360)
    Main.Position = UDim2.new(0.5, -260, 0.5, -180)
    Main.BackgroundColor3 = Theme.Bg
    Main.BackgroundTransparency = 0.1

    Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

    local Stroke = Instance.new("UIStroke", Main)
    Stroke.Transparency = 0.9

    -- Blur
    local blur = Instance.new("BlurEffect", game.Lighting)
    blur.Size = 18

    -- 🎞 Animate open
    Main.Size = UDim2.new(0,0,0,0)
    TweenService:Create(Main, TweenInfo.new(0.4, Enum.EasingStyle.Quint), {
        Size = UDim2.new(0, 520, 0, 360)
    }):Play()

    -- 🖱 Drag
    local dragging, dragStart, startPos

    Main.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = Main.Position
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            Main.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)

    -- Sidebar
    local Sidebar = Instance.new("Frame", Main)
    Sidebar.Size = UDim2.new(0, 120, 1, 0)
    Sidebar.BackgroundTransparency = 1

    local Pages = Instance.new("Frame", Main)
    Pages.Size = UDim2.new(1, -120, 1, 0)
    Pages.Position = UDim2.new(0, 120, 0, 0)
    Pages.BackgroundTransparency = 1

    local Window = {}

    function Window:CreateTab(name)
        local TabButton = Instance.new("TextButton", Sidebar)
        TabButton.Size = UDim2.new(1, 0, 0, 40)
        TabButton.Text = name
        TabButton.BackgroundTransparency = 1
        TabButton.TextColor3 = Theme.SubText
        TabButton.Font = Enum.Font.Gotham

        local Page = Instance.new("Frame", Pages)
        Page.Size = UDim2.new(1, 0, 1, 0)
        Page.Visible = false
        Page.BackgroundTransparency = 1

        local Layout = Instance.new("UIListLayout", Page)
        Layout.Padding = UDim.new(0, 10)

        TabButton.MouseButton1Click:Connect(function()
            for _, v in pairs(Pages:GetChildren()) do
                if v:IsA("Frame") then v.Visible = false end
            end

            Page.Visible = true
        end)

        local Tab = {}

        function Tab:CreateSection(name)
            local Section = Instance.new("Frame", Page)
            Section.Size = UDim2.new(1, -20, 0, 120)
            Section.BackgroundColor3 = Theme.Card

            Instance.new("UICorner", Section).CornerRadius = UDim.new(0, 10)

            local Title = Instance.new("TextLabel", Section)
            Title.Text = name
            Title.Size = UDim2.new(1, -10, 0, 20)
            Title.Position = UDim2.new(0, 10, 0, 5)
            Title.TextColor3 = Theme.Text
            Title.BackgroundTransparency = 1
            Title.Font = Enum.Font.Gotham

            local SectionLayout = Instance.new("UIListLayout", Section)
            SectionLayout.Padding = UDim.new(0, 6)

            local SectionObj = {}

            function SectionObj:CreateToggle(text, callback)
                local Toggle = Instance.new("TextButton", Section)
                Toggle.Size = UDim2.new(1, -20, 0, 30)
                Toggle.BackgroundTransparency = 1
                Toggle.Text = text
                Toggle.TextColor3 = Theme.Text
                Toggle.Font = Enum.Font.Gotham

                local State = false

                Toggle.MouseButton1Click:Connect(function()
                    State = not State

                    TweenService:Create(Toggle, TweenInfo.new(0.2), {
                        TextColor3 = State and Theme.Accent or Theme.Text
                    }):Play()

                    callback(State)
                end)
            end
            return SectionObj
        end
		function SectionObj:CreateToggle(text, callback)
			local Holder = Instance.new("Frame", Section)
			Holder.Size = UDim2.new(1, -20, 0, 30)
			Holder.BackgroundTransparency = 1

			local Label = Instance.new("TextLabel", Holder)
			Label.Text = text
			Label.Size = UDim2.new(1, -60, 1, 0)
			Label.TextColor3 = Theme.Text
			Label.BackgroundTransparency = 1
			Label.Font = Enum.Font.Gotham
			Label.TextXAlignment = Enum.TextXAlignment.Left

			local ToggleFrame = Instance.new("Frame", Holder)
			ToggleFrame.Size = UDim2.new(0, 40, 0, 20)
			ToggleFrame.Position = UDim2.new(1, -45, 0.5, -10)
			ToggleFrame.BackgroundColor3 = Color3.fromRGB(50,50,50)

			Instance.new("UICorner", ToggleFrame).CornerRadius = UDim.new(1,0)

			local Circle = Instance.new("Frame", ToggleFrame)
			Circle.Size = UDim2.new(0, 16, 0, 16)
			Circle.Position = UDim2.new(0, 2, 0.5, -8)
			Circle.BackgroundColor3 = Color3.fromRGB(255,255,255)

			Instance.new("UICorner", Circle).CornerRadius = UDim.new(1,0)

			local State = false

			local function Update()
				TweenService:Create(ToggleFrame, TweenInfo.new(0.25), {
					BackgroundColor3 = State and Theme.Accent or Color3.fromRGB(50,50,50)
				}):Play()

				TweenService:Create(Circle, TweenInfo.new(0.25), {
					Position = State and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
				}):Play()
			end

			Holder.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					State = not State
					Update()
					callback(State)
				end
			end)

			Update()
		end

        return Tab
    end

	function SectionObj:CreateSlider(text, min, max, callback)
		local Holder = Instance.new("Frame", Section)
		Holder.Size = UDim2.new(1, -20, 0, 40)
		Holder.BackgroundTransparency = 1

		local Label = Instance.new("TextLabel", Holder)
		Label.Text = text .. ": " .. min
		Label.Size = UDim2.new(1, 0, 0, 20)
		Label.TextColor3 = Theme.Text
		Label.BackgroundTransparency = 1
		Label.Font = Enum.Font.Gotham
		Label.TextXAlignment = Enum.TextXAlignment.Left

		local Bar = Instance.new("Frame", Holder)
		Bar.Size = UDim2.new(1, 0, 0, 6)
		Bar.Position = UDim2.new(0, 0, 0, 30)
		Bar.BackgroundColor3 = Color3.fromRGB(40,40,40)

		Instance.new("UICorner", Bar).CornerRadius = UDim.new(1,0)

		local Fill = Instance.new("Frame", Bar)
		Fill.Size = UDim2.new(0, 0, 1, 0)
		Fill.BackgroundColor3 = Theme.Accent

		Instance.new("UICorner", Fill).CornerRadius = UDim.new(1,0)

		local dragging = false

		Bar.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				dragging = true
			end
		end)

		UIS.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				dragging = false
			end
		end)

		UIS.InputChanged:Connect(function(input)
			if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
				local percent = math.clamp(
					(input.Position.X - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X,
					0, 1
				)

				Fill.Size = UDim2.new(percent, 0, 1, 0)

				local value = math.floor(min + (max - min) * percent)
				Label.Text = text .. ": " .. value

				callback(value)
			end
		end)
	end

	function SectionObj:CreateDropdown(text, options, callback)
		local Holder = Instance.new("Frame", Section)
		Holder.Size = UDim2.new(1, -20, 0, 35)
		Holder.BackgroundTransparency = 1
		Holder.ClipsDescendants = true

		local Button = Instance.new("TextButton", Holder)
		Button.Size = UDim2.new(1, 0, 0, 30)
		Button.Text = text
		Button.BackgroundColor3 = Color3.fromRGB(35,35,35)
		Button.TextColor3 = Theme.Text
		Button.Font = Enum.Font.Gotham

		Instance.new("UICorner", Button).CornerRadius = UDim.new(0,8)

		local List = Instance.new("Frame", Holder)
		List.Size = UDim2.new(1, 0, 0, 0)
		List.Position = UDim2.new(0, 0, 0, 30)
		List.BackgroundTransparency = 1

		local Layout = Instance.new("UIListLayout", List)

		local Open = false

		local function ToggleDropdown()
			Open = not Open

			TweenService:Create(List, TweenInfo.new(0.25), {
				Size = Open and UDim2.new(1, 0, 0, #options * 28) or UDim2.new(1, 0, 0, 0)
			}):Play()
		end

		Button.MouseButton1Click:Connect(ToggleDropdown)

		for _, option in ipairs(options) do
			local Opt = Instance.new("TextButton", List)
			Opt.Size = UDim2.new(1, 0, 0, 25)
			Opt.Text = option
			Opt.BackgroundColor3 = Color3.fromRGB(30,30,30)
			Opt.TextColor3 = Theme.SubText
			Opt.Font = Enum.Font.Gotham

			Opt.MouseButton1Click:Connect(function()
				Button.Text = text .. ": " .. option
				callback(option)
				ToggleDropdown()
			end)
		end
	end
    return Window
end

return Library
