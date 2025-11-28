pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
-- stage 1: falling objects dodger (scaffold)

--  globals
entities = {}
systems = {}

-- components

-- entity factory
function make_player(x, y)
  local e = {
    tag = "player",
    transform = {x=x, y=y, dx=0, dy=0},
    input = {},
    sprite = {w=8, h=8, col=7},
    collider = {w=8, h=8}
  }
  add(entities, e)
  return e
end

function make_obstacle(x, y)
  local e = {
    tag = "obstacle",
    transform = {x=x, y=y, dx=0, dy=1},
    sprite = {w=8, h=8, col=8},
    collider = {w=8, h=8}
  }
  add(entities, e)
  return e
end

-- systems
systems.input = function(e)
  -- fill this in later)
end

systems.movement = function(e)
  -- (weヌ█▥ll fill this in later)
end

systems.collision = function(e)
  -- (weヌ█▥ll fill this in later)
end

systems.render = function(e)
  -- (weヌ█▥ll fill this in later)
end

-- ユか🅾️な main loop
function _init()
  cls()
  make_player(60, 110)
  make_obstacle(60, 0)
end

function _update()
  for e in all(entities) do
    systems.input(e)
    systems.movement(e)
    systems.collision(e)
  end
end

function _draw()
  cls()
  for e in all(entities) do
    systems.render(e)
  end
end

__gfx__
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00700700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00077000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00077000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00700700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
