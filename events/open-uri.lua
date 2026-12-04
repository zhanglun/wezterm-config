local wezterm = require('wezterm')

-- pi 状态栏动作链接：pi 自定义 statusline 里的 OSC 8 链接使用 pi-command:// 协议，
-- 点击后在当前 pane 直接执行对应的 pi 斜杠命令（如 /plannotator-list）。
-- pi 自身不开鼠标上报，点击由 WezTerm 捕获并经 open-uri 事件转回 pi。
local M = {}

local COMMAND_SCHEME = 'pi-command://'

M.setup = function()
   wezterm.on('open-uri', function(_window, pane, uri)
      if uri:sub(1, #COMMAND_SCHEME) ~= COMMAND_SCHEME then
         return -- 其他 URI 保持默认行为（浏览器打开）
      end

      local command = uri:sub(#COMMAND_SCHEME + 1)
      if pane and command ~= '' then
         pane:paste('/' .. command)
         pane:send_text('\r')
      end
      return false -- 阻止把 pi-command:// 交给系统浏览器
   end)
end

return M
