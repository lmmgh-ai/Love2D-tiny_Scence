require("fun")

ActivityManager = require("activity_manager")




-- 主程序入口
function love.load()
    ActivityManager:load("act1")
end

function love.update(dt)
    -- 可以在此添加动画或状态更新
    ActivityManager:update(dt)
end

function love.draw()
    ActivityManager:draw()
end

function love.mousepressed(x, y, id, istouch, pressure)
    if id == 1 then
        print("左键")
        ActivityManager:start_activity("act2")
    elseif id == 2 then
        print("右键")
        ActivityManager:finish_activity()
    end
end

function love.mousemoved(x, y, dx, dy, istouch)

end

function love.mousereleased(x, y, button)

end

function love.wheelmoved(dx, dy)

end

function love.textinput(text)

end

function love.keypressed(key)

end

--退出程序 exit
function love.quit()
    -- body
    ActivityManager:quit()
end

--拖入文件目录到窗口
function love.directorydropped(path)
    ActivityManager:directorydropped(path)
end

--拖入文件到窗口
function love.filedropped(file)
    ActivityManager:filedropped(file)
end

function love.visible(v)
    --print(v and "Window is visible!" or "Window is not visible!");
end
