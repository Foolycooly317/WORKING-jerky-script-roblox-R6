-- Invisible Tool + Hold Animation
-- Put this LocalScript in StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")

local player = Players.LocalPlayer
local backpack = player:WaitForChild("Backpack")

local TOOL_NAME = "Jerky"
local ANIMATION_ID = "rbxassetid://116566472064315"

local currentTrack = nil
local humanoid = nil
local animator = nil

local function getHumanoid()
	local character = player.Character or player.CharacterAdded:Wait()
	return character:WaitForChild("Humanoid")
end

local function setupAnimator()
	humanoid = getHumanoid()

	animator = humanoid:FindFirstChildOfClass("Animator")
	if not animator then
		animator = Instance.new("Animator")
		animator.Parent = humanoid
	end
end

local function stopAnimation()
	if currentTrack then
		currentTrack:Stop()
		currentTrack:Destroy()
		currentTrack = nil
	end
end

local function playAnimation()
	stopAnimation()
	setupAnimator()

	local animation = Instance.new("Animation")
	animation.AnimationId = ANIMATION_ID

	currentTrack = animator:LoadAnimation(animation)
	currentTrack.Priority = Enum.AnimationPriority.Action
	currentTrack.Looped = true
	currentTrack:Play()
end

local function makeTool()
	-- Prevent duplicate tools
	if backpack:FindFirstChild(TOOL_NAME) then
		return
	end

	local tool = Instance.new("Tool")
	tool.Name = TOOL_NAME
	tool.RequiresHandle = false
	tool.CanBeDropped = false
	tool.Parent = backpack

	-- Invisible tool, no handle, nothing shows in your hand
	tool.Equipped:Connect(function()
		playAnimation()
	end)

	tool.Unequipped:Connect(function()
		stopAnimation()
	end)
end

player.CharacterAdded:Connect(function()
	stopAnimation()
	task.wait(1)
	makeTool()
end)

setupAnimator()
makeTool()
