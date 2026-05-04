function love.load()
    Tick = require "../engine/tick"
    DrawRectangle = false
    Tick.delay(function () DrawRectangle = true end , 1)
end

function love.draw()
    if DrawRectangle then
      love.graphics.rectangle("fill", 400, 300, 300, 200)
    end
end

function love.update(dt)
   Tick.update(dt)
end