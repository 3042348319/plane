local love = require("love")

function Text(text, x, y, font_size, fade_in, fade_out, wrap_width, align, opacity)
  font_size = font_size or "p"
  fade_in = fade_in or false
  fade_out = fade_out or false
  wrap_width = wrap_width or love.graphics.getWidth()
  align = align or "left"
  opacity = opacity or 1

  local TEXT_FADE_DUR = 5

  if fade_in then
    opacity = 0.1
  end

  local fonts = {
    h1 = love.graphics.newFont(60),
    h2 = love.graphics.newFont(50),
    h3 = love.graphics.newFont(40),
    h4 = love.graphics.newFont(30),
    h5 = love.graphics.newFont(20),
    h6 = love.graphics.newFont(10),
    p = love.graphics.newFont(16)
  }

  return {
    text = text,
    x = x,
    y = y,
    opacity = opacity,

    colors = {
      r = 1,
      g = 1,
      b = 1
    },

    setColor = function(self, r, g, b)
      self.colors.r = r
      self.colors.g = g
      self.colors.b = b
    end,

    draw = function(self, tbl_text, index)
      if self.opacity > 0 then
        if fade_in then
          if self.opacity < 1 then
            self.opacity = self.opacity + (1 / TEXT_FADE_DUR / love.timer.getFPS())
          else
            self.opacity = 1
          end
        elseif fade_out then
          if self.opacity > 0 then
            self.opacity = self.opacity - (1 / TEXT_FADE_DUR / love.timer.getFPS())
          else
            self.opacity = 0
          end
        end

        love.graphics.setColor(self.colors.r, self.colors.g, self.colors.b, self.opacity)
        love.graphics.setFont(fonts[font_size])
        love.graphics.printf(self.text, self.x, self.y, wrap_width, align)
        love.graphics.setFont(fonts.p)
      elseif tbl_text then
        table.remove(tbl_text, index)

        return false
      end

      return true
    end,

    recover = function(self)
      if fade_in then
        self.opacity = 0.1
      elseif fade_out then
        self.opacity = opacity
      end
    end
  }
end

return Text
