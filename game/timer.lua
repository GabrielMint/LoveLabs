function love.load()
	Time = 10
end

function love.update(dt)
    Time = Time - dt
	if Time <= 0 then
		print("Something")
	end
end