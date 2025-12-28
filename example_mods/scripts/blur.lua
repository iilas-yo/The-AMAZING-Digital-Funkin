function onCreatePost()
	if getPropertyFromClass('ClientPrefs', 'shaders') then
		setSpriteShader("dadref", "blur")
		setSpriteShader("boyfriendref", "blur")
	end
end

function onStepHit()
	if songName == "Disarray" then
		if curStep == 1152 then
			if getPropertyFromClass('ClientPrefs', 'shaders') then
				setSpriteShader("dadref", "blur")
				setSpriteShader("boyfriendref", "blur")
			end
			
		elseif curStep == 1920 then
			if getPropertyFromClass('ClientPrefs', 'shaders') then
				setSpriteShader("dadref", "blur")
				setSpriteShader("boyfriendref", "blur")
			end
		end
	end
end