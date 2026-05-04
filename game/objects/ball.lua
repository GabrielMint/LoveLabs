Ball = Object:extend()
Ball:implement(Physics)

function Ball:new(radius, positionX, positionY, world)
    self.radius = radius
    self.x = positionX
    self.y = positionY

    self:set_as_circle(radius, "dynamic", "ball", world)

    self.ballOperationX = false -- true goes left, false goes right
    self.ballOperationY = false -- true goes up, false goes down

    self.speed = 150
    self.shouldMove = false
end

function Ball:Update(dt)
    if not self.shouldMove and love.keyboard.isDown("space") then
        self.shouldMove = true
    end

    if self.shouldMove then
        if BallOperationY then
            self.y = Clamp(0, love.graphics.getWidth(), self.y - self.speed  * dt)
        else
            self.y = Clamp(0, love.graphics.getWidth(), self.y + self.speed  * dt)
        end

        if BallOperationX then
            self.x = Clamp(0, love.graphics.getWidth(), self.x - self.speed  * dt)
        else
            self.x = Clamp(0, love.graphics.getWidth(), self.x + self.speed  * dt)
        end

        self.speed = self.speed + 0.1
    end
end

function Ball:Draw()
    love.graphics.circle("fill", self.x, self.y, self.radius)
end

function Ball:Restart()
    Ball.positionX = 400
    Ball.positionY = 300
    Ball.shouldMove = false
end

function IsBallColliding(ball, rect)

    local testX = ball.positionX
    local testY = ball.positionY

    if ball.positionX < rect.rectanglePositionX then
        testX = rect.rectanglePositionX
    elseif ball.positionX > rect.rectanglePositionX + rect.rectangleSizeX then
        testX = rect.rectanglePositionX + rect.rectangleSizeX
    end

    if ball.positionY < rect.rectanglePositionY then
        testY = rect.rectanglePositionY
    elseif ball.positionY > rect.rectanglePositionY + rect.rectangleSizeY then
        testY = rect.rectanglePositionY + rect.rectangleSizeY
    end

    local distX = ball.positionX - testX
    local distY = ball.positionY - testY
    local distance = math.sqrt((distX * distX) + (distY * distY))

    --print("Position: " .. distX .. ", " .. distY .. "| Distance: " .. distance)

    if distance <= ball.radius then
        return true
    end

    return false
end
