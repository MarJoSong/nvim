return {
    {
        "folke/snacks.nvim",
        opts = function(_, opts)
            local msg_file = os.getenv("HOME") .. "/.cache/nvim_msgs.log"
            -- 换成你自己的域名
            local broker = "lic.mindopt.alibaba.net"
            local port = "1883"
            local topic = "lazyvim/alerts"

            -- 异步检查并启动 mosquitto_sub
            vim.system({ "pgrep", "-f", string.format("[m]osquitto_sub.*%s", topic) }, { text = true }, function(obj)
                -- 如果返回码非 0，说明没找到进程，准备启动
                if obj.code ~= 0 then
                    vim.schedule(function()
                        -- 使用 vim.system 异步启动，无需 nohup
                        -- stdout/stderr 直接重定向到文件
                        vim.system({
                            "mosquitto_sub",
                            "-h",
                            broker,
                            "-p",
                            port,
                            "-t",
                            topic,
                        }, {
                            stdout = function(err, data)
                                if data then
                                    local f = io.open(msg_file, "a")
                                    if f then
                                        f:write(data)
                                        f:close()
                                    end
                                end
                            end,
                            stderr = function(err, data)
                                if data then
                                    local f = io.open(msg_file, "a")
                                    if f then
                                        f:write(data)
                                        f:close()
                                    end
                                end
                            end,
                            detach = true, -- 即使 Neovim 崩溃，进程也可以独立存在（可选）
                        })
                    end)
                end
            end)

            local uv = vim.uv or vim.loop
            if _G.mqtt_timer then
                _G.mqtt_timer:stop()
                _G.mqtt_timer:close()
            end

            local timer = uv.new_timer()
            if timer then
                _G.mqtt_timer = timer
                local last_size = vim.fn.getfsize(msg_file)
                if last_size == -1 then
                    last_size = 0
                end

                timer:start(
                    1000,
                    2000,
                    vim.schedule_wrap(function()
                        local current_size = vim.fn.getfsize(msg_file)
                        if current_size <= 0 or current_size <= last_size then
                            if current_size < last_size then
                                last_size = current_size
                            end
                            return
                        end

                        local read_f = io.open(msg_file, "r")
                        if read_f then
                            read_f:seek("set", last_size)
                            local new_content = read_f:read("*a")
                            read_f:close()

                            if new_content and new_content ~= "" then
                                for line in new_content:gmatch("[^\r\n]+") do
                                    -- 解析 [标题]内容 格式
                                    local title, body = line:match("^%[(.-)%]%s*(.*)")
                                    Snacks.notifier.notify(body or line, "info", {
                                        title = title or "MQTT 通知",
                                        timer = 5000,
                                    })
                                end
                            end
                            last_size = current_size
                        end
                    end)
                )
            end

            vim.api.nvim_create_autocmd("VimLeavePre", {
                callback = function()
                    vim.system({ "pkill", "-f", string.format("[m]osquitto_sub.*%s", topic) })
                    if _G.mqtt_timer then
                        _G.mqtt_timer:stop()
                        _G.mqtt_timer:close()
                    end
                end,
            })
        end,
    },
}
