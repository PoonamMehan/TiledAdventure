function love.conf(t)
    t.identity = "TiledAdventure"
    t.title = "Tiled Adventure"
    t.version = "11.4"
    t.window.width = 800
    t.window.height = 640
    t.window.resizable = false
    t.window.vsync = 1

    t.modules.joystick = false
    t.modules.physics = false
end