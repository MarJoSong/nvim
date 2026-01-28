return {
    {
        "folke/snacks.nvim",
        opts = function(_, opts)
            local msg_file = os.getenv("HOME") .. "/.cache/nvim_msgs.log"
            -- 换成你自己的域名
            local broker = "lic.mindopt.alibaba.net"
            local port = "1883"
            local topic = "lazyvim/alerts"

            -- 启动后台订阅, 查找是否已经有针对该 topic 的 mosquitto_sub 进程
            local check_cmd = string.format("pgrep -f '[m]osquitto_sub.*%s'", topic)
            local handle = io.popen(check_cmd)
            local running_pid = ""
            if handle ~= nil then
                running_pid = handle:read("*a")

                handle:close()
            end

            if running_pid == "" then
                -- 只有没找到进程时才启动
                local cmd =
                    string.format("nohup mosquitto_sub -h %s -p %s -t %s >> %s 2>&1 &", broker, port, topic, msg_file)
                os.execute(cmd)
                -- 并在 Neovim 里记录状态
                vim.g.mqtt_started = true
            end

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
                    -- 同样使用 [m] 技巧确保精准杀掉订阅进程
                    os.execute(string.format("pkill -f '[m]osquitto_sub.*%s'", topic))
                    if _G.mqtt_timer then
                        _G.mqtt_timer:stop()
                        _G.mqtt_timer:close()
                    end
                end,
            })
        end,
    },
}
