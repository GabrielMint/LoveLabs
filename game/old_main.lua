require("rect")
require("ball")
require("math")

-- General Rect
RectanglePositionOffsetY = 20
RectangleSizeX = 100
RectangleSizeY = 20

-- UpperRect
UpperRect = {}
UpperRectangleX = 400
UpperRectangleY = 20
UpperScore = 0

-- BottomRect
BottomRect = {}
BottomRectangleX = 400
BottomRectangleY = love.graphics.getHeight() - RectangleSizeY - 20
BottomScore = 0

function love.load()
    Object = require 'object'
    require 'rect'

    local imagedata = love.image.newImageData("/assets/pong-64.png")
    love.window.setIcon(imagedata)

    local ball = Ball:new(CreateBall(12, 400, 300))

    UpperRect = Rect(UpperRectangleX, RectangleSizeY, RectangleSizeX, RectangleSizeY)
    BottomRect = Rect(BottomRectangleX, BottomRectangleY, RectangleSizeX, RectangleSizeY)
    
    LeftBoundRect = CreateRect(0-5, 0, 5, love.graphics.getHeight())
    RightBoundRect = CreateRect(love.graphics.getWidth(), 0, 5, love.graphics.getHeight())
    UpperBoundRect = CreateRect(0, 0-5, love.graphics.getWidth(), 5)
    BottomBoundRect = CreateRect(0, love.graphics.getHeight(), love.graphics.getWidth(), 5)
end

function love.draw()
    -- Objects
    Ball:Draw()
    UpperRect:Draw()
    BottomRect:Draw()

    -- BoundSides
    LeftBoundRect:Draw()
    RightBoundRect:Draw()
    UpperBoundRect:Draw()
    BottomBoundRect:Draw()

    -- Score
    love.graphics.print(tostring(UpperScore), math.floor(love.graphics.getWidth()/2), math.floor((love.graphics.getHeight()/2)/2), 0, 5)
    love.graphics.print(tostring(BottomScore), love.graphics.getWidth()/2, (love.graphics.getHeight()/2) + (love.graphics.getHeight()/2)/2, 0, 5)
end

function love.update(dt)
    if IsBallColliding(Ball, BottomRect) or IsBallColliding(Ball, UpperRect) then
            BallOperationY = not BallOperationY
        end

    if IsBallColliding(Ball, LeftBoundRect) or IsBallColliding(Ball, RightBoundRect) then
            BallOperationX = not BallOperationX
        end

    if IsBallColliding(Ball, UpperBoundRect) then
        BottomScore = BottomScore + 1
        RestartBall()
        Ball.speed = 150;
    end

    if IsBallColliding(Ball, BottomBoundRect) then
        UpperScore = UpperScore + 1
        RestartBall()
        Ball.speed = 150;
    end
end