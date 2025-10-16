local love = require("love")
local Player = require("player")
local Game = require("states/game")

local game = Game()

function love.load()
  love.mouse.setVisible(false)
  mouse_x, mouse_y = 0, 0

  local show_debug = false

  player = Player(show_debug)
end

function love.update(dt)
  mouse_x, mouse_y = love.mouse.getPosition()
  if game.state.running then
    player:moveplayer()
  end
end

function love.keypressed(key)
  if game.state.running then
    if key == 'w' then
      player.thrusting = true
    elseif key == 'escape' then
      game:change_state("pause")
    end
  elseif game.state.pause then
    if key == 'escape' then
      game:change_state("running")
    end
  end
end

function love.keyreleased(key)
  if game.state.running then
    if key == 'w' then
      player.thrusting = false
    end
  end
end

function love.draw()
  if game.state.running then
    player:draw("running")
    game.text.pause:recover()
  elseif game.state.pause then
    player:draw("pause")
    game:draw(game.state.pause)
  end

  love.graphics.setColor(1, 1, 1, 1)
  love.graphics.print(love.timer.getFPS(), 10, 10)
end
