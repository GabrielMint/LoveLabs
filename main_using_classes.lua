require 'engine'
require 'game'

function love.load()

    World = love.physics.newWorld(0, 0, true)

    GameBall = Ball(12, 400, 300, World)

    UpperBracket = Rect(400, 20, 100, 20, "upper", "bracket", World)
    BottomBracket = Rect(400, love.graphics.getHeight() - 40, 100, 20, "bottom", "bracket", World)

    LeftBoundRect = Rect(0-5, 0, 5, love.graphics.getHeight(), "none", "bound", World)
    RightBoundRect = Rect(love.graphics.getWidth(), 0, 5, love.graphics.getHeight(), "none", "bound", World)
    UpperBoundRect = Rect(0, 0-5, love.graphics.getWidth(), 5, "none", "bound", World)
    BottomBoundRect = Rect(0, love.graphics.getHeight(), love.graphics.getWidth(), 5, "none", "bound", World)
end

function love.draw()
    UpperBracket:Draw()
    BottomBracket:Draw()

    LeftBoundRect:Draw()
    RightBoundRect:Draw()
    UpperBoundRect:Draw()
    BottomBoundRect:Draw()

    GameBall:Draw()
end

function love.update(dt)
    UpperBracket:Update(dt)
    BottomBracket:Update(dt)

    GameBall:Update(dt)
end