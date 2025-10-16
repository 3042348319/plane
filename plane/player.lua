local love = require("love")

function Player(debugging)
  local SHIP_SIZE = 30
  local VIEW_ANGLE = math.rad(90)

  debugging = debugging or false

  return {
    x = love.graphics.getWidth() / 2,
    y = love.graphics.getHeight() / 2,
    radius = SHIP_SIZE / 2,
    angle = VIEW_ANGLE,
    rotation = 0,
    thrusting = false,
    thrust = {
      x = 0,
      y = 0,
      speed = 0.7,
      flame = 0,
      max_flame = 20
    },
    is_in = true,

    draw_flame_thrust = function(self, filltype, color)
      love.graphics.setColor(color)

      love.graphics.polygon(
        filltype,
        self.x + ((self.radius / 2 + self.thrust.flame) * math.cos(self.angle + math.rad(180))),
        self.y - ((self.radius / 2 + self.thrust.flame) * math.sin(self.angle + math.rad(180))),
        self.x + self.radius / 2 * math.sqrt(3) / 2 * math.cos(self.angle - math.rad(90)) +
        self.radius / 2 * math.cos(self.angle + math.rad(180)),
        self.y - self.radius / 2 * math.sin(self.angle - math.rad(180)) -
        self.radius / 2 * math.sqrt(3) / 2 * math.sin(self.angle - math.rad(90)),
        self.x + self.radius / 2 * math.sqrt(3) / 2 * math.cos(self.angle + math.rad(90)) +
        self.radius / 2 * math.cos(self.angle + math.rad(180)),
        self.y - self.radius / 2 * math.sin(self.angle - math.rad(180)) -
        self.radius / 2 * math.sqrt(3) / 2 * math.sin(self.angle + math.rad(90))
      )
    end,

    draw = function(self, state)
      local opacity = 1

      if state == "pause" then
        opacity = 0.5
      end

      if state == "running" then
        if self.thrusting then
          if self.thrust.flame < self.thrust.max_flame then
            self.thrust.flame = self.thrust.flame + 50 / love.timer.getFPS()
          elseif self.thrust.flame > self.thrust.max_flame then
            self.thrust.flame = self.thrust.max_flame
          end
        else
          if self.thrust.flame > 0 then
            self.thrust.flame = self.thrust.flame - 30 / love.timer.getFPS()
          elseif self.thrust.flame < 0 then
            self.thrust.flame = 0
          end
        end
      end

      self:draw_flame_thrust("fill", { 255 / 255, 102 / 255, 25 / 255, opacity })
      self:draw_flame_thrust("line", { 1, 0.16, 0, opacity })

      if debugging then
        love.graphics.setColor(1, 0, 0)

        love.graphics.rectangle(
          "fill",
          self.x - 1,
          self.y - 1,
          2,
          2
        )

        love.graphics.circle("line", self.x, self.y, self.radius * 0.8)

        love.graphics.circle(
          "fill",
          self.x + ((self.radius / 2 + self.thrust.flame) * math.cos(self.angle + math.rad(180))),
          self.y - ((self.radius / 2 + self.thrust.flame) * math.sin(self.angle + math.rad(180))),
          self.radius * 0.2
        )
      end

      love.graphics.setColor(1, 1, 1, opacity)

      love.graphics.polygon(
        "line",
        self.x + (self.radius * math.cos(self.angle)),
        self.y - (self.radius * math.sin(self.angle)),
        self.x + self.radius * math.cos(self.angle + math.rad(120)),
        self.y - self.radius * math.sin(self.angle + math.rad(120)),
        self.x + self.radius * math.cos(self.angle + math.rad(240)),
        self.y - self.radius * math.sin(self.angle + math.rad(240))
      )
    end,

    moveplayer = function(self)
      local FPS = love.timer.getFPS()
      local friction = 0.9

      self.rotation = 2 * math.pi / FPS * 0.5

      if self.x + self.radius + self.thrust.flame < 0 or self.x - self.radius - self.thrust.flame > love.graphics.getWidth() then
        self.is_in = false
      elseif self.y + self.radius + self.thrust.flame < 0 or self.y - self.radius - self.thrust.flame > love.graphics.getHeight() then
        self.is_in = false
      end

      if love.keyboard.isDown("a") then
        self.angle = self.angle + self.rotation
      end

      if love.keyboard.isDown("d") then
        self.angle = self.angle - self.rotation
      end

      if self.thrusting then
        self.thrust.x = self.thrust.x + self.thrust.speed * math.cos(self.angle) / FPS
        self.thrust.y = self.thrust.y - self.thrust.speed * math.sin(self.angle) / FPS
      else
        if self.thrust.x ~= 0 or self.thrust.y ~= 0 then
          self.thrust.x = self.thrust.x - self.thrust.x * friction / FPS
          self.thrust.y = self.thrust.y - self.thrust.y * friction / FPS
        end
      end

      self.x = self.x + self.thrust.x
      self.y = self.y + self.thrust.y

      if not self.is_in then
        if self.x + self.radius < 0 then
          self.x = love.graphics.getWidth() + self.radius
          self.is_in = true
        elseif self.x + self.radius > love.graphics.getWidth() then
          self.x = -self.radius
          self.is_in = true
        end
        if self.y + self.radius < 0 then
          self.y = love.graphics.getHeight() + self.radius
          self.is_in = true
        elseif self.y + self.radius > love.graphics.getHeight() then
          self.y = -self.radius
          self.is_in = true
        end
      end
    end
  }
end

return Player
