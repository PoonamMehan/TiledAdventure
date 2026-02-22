local sti = require("libs.sti")
local Player = require("player")

local map
local player

function love.load()
    love.graphics.setDefaultFilter("nearest", "nearest")
    love.graphics.setBackgroundColor(0.1, 0.1, 0.15)

    map = sti("maps/gameLevel.lua")

    local spawnX, spawnY = 64, 64
    for _, layer in ipairs(map.layers) do
        if layer.type == "objectgroup" and layer.name == "Spawn" then
            for _, obj in ipairs(layer.objects) do
                if obj.name == "PlayerSpawn" then
                    spawnX = obj.x
                    spawnY = obj.y
                end
            end
        end
    end

    player = Player.new(spawnX, spawnY)
end

function love.update(dt)
    dt = math.min(dt, 1/30)

    player:update(dt, function(x, y, w, h)
        return checkWallCollision(x, y, w, h)
    end)

    map:update(dt)
end

function love.draw()
    if map.layers["grass"] then
        map:drawLayer(map.layers["grass"])
    end

    if map.layers["Decorations"] then
        map:drawLayer(map.layers["Decorations"])
    end

    player:draw()

    if map.layers["Walls"] then
        map:drawLayer(map.layers["Walls"])
    end
end

function love.keypressed(key)
    if key == "escape" then
        love.event.quit()
    end
end

function checkWallCollision(x, y, w, h)
    local wallLayer = map.layers["Walls"]
    if not wallLayer then return false end

    local tileW = map.tilewidth
    local tileH = map.tileheight

    local checkPoints = {
        {x + 2, y + 2},
        {x + w - 2, y + 2},
        {x + 2, y + h - 2},
        {x + w - 2, y + h - 2},
        {x + w/2, y + 2},
        {x + w/2, y + h - 2},
        {x + 2, y + h/2},
        {x + w - 2, y + h/2},
    }

    for _, point in ipairs(checkPoints) do
        local tileX = math.floor(point[1] / tileW) + 1
        local tileY = math.floor(point[2] / tileH) + 1

        if tileX < 1 or tileX > map.width or tileY < 1 or tileY > map.height then
            return true
        end

        if wallLayer.data[tileY] and wallLayer.data[tileY][tileX] then
            local tile = wallLayer.data[tileY][tileX]
            if tile and tile.gid and tile.gid > 0 then
                return true
            end
        end
    end

    return false
end
