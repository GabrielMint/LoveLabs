local path = ...
if not path:find("init") then
  require(path .. ".script.object")
  require(path .. ".physics.physics")
  require(path .. ".gameobjects.gameobject")
  require(path .. ".gameobjects.rectangle")
  require(path .. ".gameobjects.circle")
end
