-- A physics mixin. Responsible for turning the game object it's attached to into a full fledged physics object.
-- Currently the only default way to add collision to objects is via this mixin.
-- In the future I want to create a way that doesn't make use of box2d for simpler games, but that also uses roughly the same API so that gameplay code doesn't have to be different regardless of which one you're using.
-- Using any of the "set_as" init functions requires the game object to have a group attached to it.
Physics = Object:extend()

-- Sets this object as a physics rectangle.
-- Its body_type can be either 'static', 'dynamic' or 'kinematic' (see box2d for more info) and its tag has to have been created in group:set_as_physics_world.
-- Its .shape variable is set to a Rectangle instance and this instance is updated to be in sync with the physics body every frame.
function Physics:set_as_rectangle(w, h, body_type, tag, world)
  --if not self.group then error("The GameObject must have a group defined for the Physics mixin to function") end
  self.tag = tag
  self.shape = Rectangle(self.x, self.y, w, h)
  self.body = love.physics.newBody(world, self.x, self.y, body_type or "dynamic")
  local shape = love.physics.newRectangleShape(self.w, self.h)
  self.fixture = love.physics.newFixture(self.body, shape)
  self.fixture:setUserData(self.id)
  -- self.fixture:setCategory(self.group.collision_tags[tag].category)
  -- self.fixture:setMask(unpack(self.group.collision_tags[tag].masks))
  -- if #self.group.trigger_tags[tag].triggers > 0 then
  --   self.sensor = love.physics.newFixture(self.body, shape)
  --   self.sensor:setUserData(self.id)
  --   self.sensor:setSensor(true)
  -- end
  return self
end

function Physics:set_as_circle(rs, body_type, tag, world)
  --if not self.group then error("The GameObject must have a group defined for the Physics mixin to function") end
  self.tag = tag
  self.shape = Circle(self.x, self.y, rs)
  self.body = love.physics.newBody(world, self.x, self.y, body_type or "dynamic")
  local shape = love.physics.newCircleShape(rs)
  self.fixture = love.physics.newFixture(self.body, shape)
  self.fixture:setUserData(self.id)
  -- self.fixture:setCategory(self.group.collision_tags[tag].category)
  -- self.fixture:setMask(unpack(self.group.collision_tags[tag].masks))
  -- if #self.group.trigger_tags[tag].triggers > 0 then
  --   self.sensor = love.physics.newFixture(self.body, shape)
  --   self.sensor:setUserData(self.id)
  --   self.sensor:setSensor(true)
  --end
  return self
end