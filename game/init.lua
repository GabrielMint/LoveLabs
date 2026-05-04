local path = ...
if not path:find("init") then
  require(path .. ".objects.rect")
  require(path .. ".objects.ball")
end
