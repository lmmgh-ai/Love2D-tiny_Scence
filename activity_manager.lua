local _act = require("activity") --模板
local activity_manager = {
    _activity = {},              --页面集合
}

-- 启动新Activity 不销毁原activity
function activity_manager:start_activity(path, param)
    if #self._activity >= 1 then
        --获取栈顶activity
        local _activity = self._activity
        local ac1 = _activity[1]
        --当前activity失去焦点
        if rawget(ac1, "onPause") then
            ac1:onPause()
        end
        --当前activity不可见
        if rawget(ac1, "onStop") then
            ac1:onStop()
        end
    end
    --加载新activity
    local activity = require(path)
    assert(activity, "读取文件异常")
    setmetatable(activity, _act) --继承模板
    --添加到栈
    table.insert(self._activity, 1, activity)
    --加载资源回调
    if rawget(activity, "onCreate") then
        activity:onCreate(self, param)
    end
    --当前activity可见
    if rawget(activity, "onStart") then
        activity:onStart()
    end
    --当前activity获取焦点
    if rawget(activity, "onResume") then
        activity:onResume()
    end
    print("当前界面数量:" .. #self._activity)
    return activity
end

-- 销毁当前Activity
function activity_manager:finish_activity()
    if #self._activity <= 1 then
        success = love.window.showMessageBox("title", "关闭程序", nil, true)
    else
        local _activity = self._activity
        local ac1 = _activity[1]
        local ac2 = _activity[2]
        --当前activity失去焦点
        if rawget(ac1, "onPause") then
            ac1:onPause()
        end
        --当前activity不可见
        local result = {};
        if rawget(ac1, "onStop") then
            result = ac1:onStop()
        end
        --执行后一个activity onResult回调
        if rawget(ac2, "onResult") then --接收回调
            ac2:onResult(ac1.name, result)
        end
        --当前activity销毁
        if rawget(ac1, "onDestroy") then
            ac1:onDestroy()
        end
        --销毁顶层activity
        table.remove(_activity, 1)
        --已销毁顶层activity 开启启动当前ativity
        --获取当前栈顶activity
        local ac1 = _activity[1]
        --当前activity可见
        if rawget(ac1, "onStart") then
            ac1:onStart()
        end
        --当前activity获取焦点
        if rawget(ac1, "onResume") then
            ac1:onResume()
        end
        return ac2
    end
end

-- 分发LÖVE回调到当前Activity
function activity_manager:load(path)
    self:start_activity(path)
end

--迭代 activity可见时调用
function activity_manager:update(dt)
    if self._activity[1] then
        self._activity[1]:update(dt)
    end
end

--绘图 activity可见时调用
function activity_manager:draw()
    if self._activity[1] then
        self._activity[1]:draw(dt)
    end
end

--退出程序 exit
function activity_manager:quit()
    -- body
end

--拖入文件目录到窗口
function activity_manager:directorydropped(path)
    print(tostring(path))
end

--拖入文件到窗口
function activity_manager:filedropped(file)
    print(tostring(file))
end

--屏幕方向切换
function activity_manager:displayrotated(index, orientation)

end

--[[
-- 其他LÖVE回调的分发
local callbacks = {
    "keypressed", "keyreleased", "mousepressed", "mousereleased",
    "mousemoved", "wheelmoved", "textinput", "resize"
}

for _, callback in ipairs(callbacks) do
    activity_manager[callback] = function(...)
        local current = activity_manager.currentActivity
        if current and current[callback] then
            current[callback](current, ...)
        end
    end
end]]
return activity_manager
