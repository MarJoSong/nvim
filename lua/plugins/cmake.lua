return {
    "Civitasv/cmake-tools.nvim",
    config = function()
        require("cmake-tools").setup({
            cmake_build_directory = function()
                return "build/${variant:buildType}"
            end,
            cmake_build_options = { "-j6" },
        })
    end,
}
