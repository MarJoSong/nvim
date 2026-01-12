-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- 保存并运行当前文件
vim.keymap.set("n", "<leader>rx", function()
    -- 先保存当前文件
    vim.cmd("silent! write")

    -- 获取当前文件的绝对路径
    local file = vim.fn.expand("%:p")
    local file_type = vim.bo.filetype
    local escaped_file = vim.fn.shellescape(file)
    local output_bin = vim.fn.shellescape(vim.fn.expand("%:p:r"))

    -- 定义运行逻辑（支持函数，以便处理复杂编译）
    local run_logic = {
        lua = "lua " .. escaped_file,
        python = "python3 " .. escaped_file,
        cpp = string.format("g++ -Wall %s -o %s && %s", escaped_file, output_bin, output_bin),
        c = string.format("gcc -Wall %s -o %s && %s", escaped_file, output_bin, output_bin),
        go = "go run " .. escaped_file,
        sh = "bash " .. escaped_file,
    }

    -- 2. 获取命令
    local cmd = run_logic[file_type] .. "; echo ''; echo -n 'Run finished and press enter to exit'; read"
    -- 3. 在 LazyVim 内置终端运行 (使用 Snacks.terminal)
    if Snacks then
        Snacks.terminal(cmd)
    else
        -- 如果你的 LazyVim 版本较旧没有 Snacks，使用默认 term
        vim.cmd("split | term " .. cmd)
    end
end, { desc = "Run file" })
