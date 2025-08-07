local activity = {
    path = "",            --本体文件路径
    name = "",            --自定义名称
    ActivityManager = {}, --管理器索引
}
activity.__index = activity
----自身回调开始
function activity:onCreate(last_name, param)
    -- 初始化界面资源
    print("Activity created: " .. self.name)
end

function activity:onStart()
    -- 界面变为可见时调用
    print("Activity started: " .. self.name)
end

function activity:onResume()
    -- 界面获得焦点时调用
    print("Activity resumed: " .. self.name)
end

function activity:onPause()
    -- 界面失去焦点时调用
    print("Activity paused: " .. self.name)
end

function activity:onStop()
    -- 界面不可见时调用
    print("Activity stopped: " .. self.name)
    return {}; --返回值给前一个activity 前一个activity的onResult的参数
end

function activity:onDestroy()
    -- 销毁界面资源
    print("Activity destroyed: " .. self.name)
    return {}; --返回值给前一个activity 前一个activity的onResult的参数
end

function activity:onResult(result_name, param)
    --接受返回值时调用
    print("Activity onResuit: " .. self.name .. "接受返回值:" .. result_name)
end

--love回调
--load被create代替
function activity:update(dt)
    -- 默认更新逻辑
end

function activity:draw()
    -- 默认绘制逻辑
end

--函数
function activity:back()
    --返回上一级
end

function activity:finish()
    --销毁当前
end

return activity
