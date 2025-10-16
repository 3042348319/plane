local love = require("love")
local Text = require("../components/Text")

local text = {
  pause = Text(
    "PAUSE",
    0,
    love.graphics.getHeight() * 0.4,
    "h1",
    false,
    false,
    love.graphics.getWidth(),
    "center"
  )
}

function Game()
  text = text

  return {
    text = text,
    state = {
      menu = false,
      pause = false,
      running = true,
      game_over = false
    },

    change_state = function(self, state)
      self.state.menu = state == "menu"
      self.state.pause = state == "pause"
      self.state.running = state == "running"
      self.state.game_over = state == "game_over"
    end,

    draw = function(self, faded)
      if faded then
        text.pause:draw()
      end
    end
  }
end

return Game
