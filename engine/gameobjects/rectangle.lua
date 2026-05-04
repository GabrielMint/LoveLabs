Rectangle = Object:extend()
Rectangle:implement(Physics)

function Rectangle:init(x, y, w, h)
    self.x, self.y = self.x or 0, self.y or 0
    self.w, self.h = self.w or 0, self.h or 0
end