Rect = Object:extend()
Rect:implement(Physics)

function Rect:new(positionX, positionY, sizeX, sizeY, player, role, world)
    self.w = sizeX
    self.h = sizeY
    self.x = positionX
    self.y = positionY
    self.role = role
    self.control = {}

    if role == "bracket" then
        body_type = "dynamic"
    else
        body_type = "static"
    end

    if player == "upper" then
        self.control.left = "left"
        self.control.right = "right"
    elseif player == "bottom" then
        self.control.left = "a"
        self.control.right = "d"
    end

    self.speed = 200
    self:set_as_rectangle(sizeX, sizeY, body_type, role, world)
end

function Rect:Update(dt)
    if self.role == "bracket" then
        if love.keyboard.isDown(self.control.left) then
            self.x = Clamp(0, love.graphics.getWidth() - self.w, self.x - self.speed  * dt)
        end

        if love.keyboard.isDown(self.control.right) then
            self.x = Clamp(0, love.graphics.getWidth() - self.w, self.x + self.speed  * dt)
        end
    end
end

function Rect:Draw()
    love.graphics.rectangle("fill", self.x, self.y, self.w, self.h)
end

function Clamp(min, val, max)
    return math.max(min, math.min(val, max));
end