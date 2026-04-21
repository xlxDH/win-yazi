-- -------------------------
-- Yazi Windows 11 Lua 初始化配置
-- -------------------------

-- 快捷键映射示例
local function map(mode, key, action)
    -- Yazi 内置 map 函数
    pcall(function() yazi.keymap(mode, key, action) end)
end

-- 打开文件
map("n", "k", ":OpenFile")

-- 标记文件
map("n", "m", ":ToggleMark")

-- 跳转到字符
map("n", "f", ":JumpToChar")

-- 分屏切换
map("n", "<C-h>", ":TogglePane left")
map("n", "<C-l>", ":TogglePane right")

-- 启用插件
local plugins = {"lsar","chmod","jump-to-char","smart-enter","full-border","toggle-pane","sudo-demo","vcs-files"}
for _, plugin in ipairs(plugins) do
    pcall(function() require(plugin) end)
end


