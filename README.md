## 通用场景管理器 (Love2D)

**描述:**

本身断断续续使用Love2d几年了,一直毫无章序写代码,今日突发奇想把一些库整理起来以备后用!!

本库为后续开发[节点编辑器,工作流编辑器]提供无依赖便携库支持....

**思维导图:**



**兼容性相关**

推荐love2D版本:≥`11.4`:

*平台兼容性验证 版本`love2D 11.5`:*

- [x] **Windows** 
- [x] **`Linux`**
- [x] **`MocOS`**
- [ ] **`Web`**
- [x] **`Android`**

**功能/特点:**

1. 简单的架构设计
2. love事件委托
3. 参考android的activity生命周期
4. 界面唯一(require特性)

**主要文件:**

```lua
--activity.lua--活动模板 所有activity继承它方法但是回调必须重写 
--activity_manager.lua--活动管理器
```

**参数:**

```lua
--activity_manager.lua
local ActivityManager = {
    _activity = {},              --页面集合
}
```

```lua
--activity.lua
local activity = {
    path = "",            --本体文件路径
    name = "",            --自定义名称
    ActivityManager = {}, --管理器索引
}
```

**成员函数:**

```lua
--activity_manager.lua
--1.不销毁当前activity 启动一个新的activity
activity_manager:start_activity(path, param)
--2.销毁当前activity 并返回前一个activity
activity_manager:finish_activity()
```

```lua
--activity.lua
```

**回调:**

```lua
--activity_manager.lua
--需要委托给love回调(名称相同,参数相同)
activity_manager:load()
activity_manager:update(dt)
activity_manager:draw()
activity_manager:quit()--退出程序
activity_manager:directorydropped(path)--拖入目录到窗口
activity_manager:filedropped(file)--拖入文件到窗口
activity_manager:displayrotated(index, orientation)--屏幕方向切换
```

```lua
--activity.lua
--1.初始资源
activity:onCreate(last_name, param)
--2.界面可见
activity:onStart()
--3.界面获取焦点 
activity:onResume()
--4.界面失去焦点
activity:onPause()
--5.界面不可见
activity:onStop()
--6.界面销毁
activity:onDestroy()
--7.返回值回调
activity:onResult(result_name, param)
--8.界面可见后 循环
activity:update(dt)
--9.界面可见后 绘图
activity:draw()
```

**演示:**

```lua
--初始对象

```

