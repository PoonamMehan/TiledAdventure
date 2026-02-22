local Player = {}
Player.__index = Player

function Player.new(x, y)
    local self = setmetatable({}, Player)
    self.x = x or 100
    self.y = y or 100
    self.width = 24
    self.height = 24
    self.speed = 150

    self.color = {0.2, 0.6, 1.0}
    self.outlineColor = {0.1, 0.3, 0.6}

    self.lastDx = 0
    self.lastDy = 1

    return self
end

function Player:update(dt, checkCollision)
    local dx, dy = 0, 0

    if love.keyboard.isDown("w") or love.keyboard.isDown("up") then
        dy = -1
    end
    if love.keyboard.isDown("s") or love.keyboard.isDown("down") then
        dy = 1
    end
    if love.keyboard.isDown("a") or love.keyboard.isDown("left") then
        dx = -1
    end
    if love.keyboard.isDown("d") or love.keyboard.isDown("right") then
        dx = 1
    end

    if dx ~= 0 or dy ~= 0 then
        self.lastDx = dx
        self.lastDy = dy
    end

    if dx ~= 0 and dy ~= 0 then
        local len = math.sqrt(dx * dx + dy * dy)
        dx = dx / len
        dy = dy / len
    end

    local newX = self.x + dx * self.speed * dt
    local newY = self.y + dy * self.speed * dt

    if checkCollision then
        if not checkCollision(newX, self.y, self.width, self.height) then
            self.x = newX
        end
        if not checkCollision(self.x, newY, self.width, self.height) then
            self.y = newY
        end
    else
        self.x = newX
        self.y = newY
    end
end

function Player:draw()

    -- body
    love.graphics.setColor(self.color)
    love.graphics.rectangle("fill",
        self.x, self.y,
        self.width, self.height,
        3
    )

    -- eyes
    local eyeOffsetX = self.lastDx * 1.5
    local eyeOffsetY = self.lastDy * 1
    love.graphics.setColor(1, 1, 1)
    love.graphics.circle("fill", self.x + 8 + eyeOffsetX, self.y + 8 + eyeOffsetY, 3)
    love.graphics.circle("fill", self.x + 16 + eyeOffsetX, self.y + 8 + eyeOffsetY, 3)

    -- pupils
    love.graphics.setColor(0, 0, 0)
    love.graphics.circle("fill", self.x + 8 + eyeOffsetX * 1.5, self.y + 8 + eyeOffsetY * 1.5, 1.5)
    love.graphics.circle("fill", self.x + 16 + eyeOffsetX * 1.5, self.y + 8 + eyeOffsetY * 1.5, 1.5)

    love.graphics.setColor(1, 1, 1)
end

function Player:getCenter()
    return self.x + self.width / 2, self.y + self.height / 2
end

return Player