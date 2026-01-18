return {
		{
				"stevearc/conform.nvim",
				opts = {
						formatters_by_ft = {
								cs = { "csharpier" },
								-- java = { "clang_format" },
								java = { "google-java-format" },
						},
						formatters = {
								google_java_format = {
										prepend_args = { "--aosp" },  -- 4 空格缩进
								},
						},
						-- 关键配置：禁用 lsp_fallback
						default_format_opts = {
								lsp_fallback = false,
						},
				},
		},
}
