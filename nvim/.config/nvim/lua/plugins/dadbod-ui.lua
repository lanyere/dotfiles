return {
	"kristijanhusak/vim-dadbod-ui",
	dependencies = { "tpope/vim-dadbod" },
	cmd = { "DBUI", "DBUIToggle" },
	keys = {
		{
			"<leader>db",
			function()
				local handle = io.popen("lsof -i :3307 | grep LISTEN")
				local result = handle:read("*a")
				handle:close()

				if result == "" then
					vim.notify("Поднимаю SSH туннель...", vim.log.levels.INFO)

					vim.g.ssh_tunnel_job = vim.fn.jobstart("ssh -N whatcrmdb", {
						detach = false,
						on_exit = function(_, code)
							if code ~= 0 and code ~= 143 then
								vim.notify("SSH туннель отключён", vim.log.levels.WARN)
							end
						end,
					})

					-- Проверяем каждые 500ms, максимум 10 раз (5 секунд)
					local function wait_and_open(attempts)
						local h = io.popen("lsof -i :3307 | grep LISTEN")
						local r = h:read("*a")
						h:close()

						if r ~= "" then
							vim.notify("Туннель готов!", vim.log.levels.INFO)
							vim.cmd("DBUIToggle")
						elseif attempts > 0 then
							vim.defer_fn(function()
								wait_and_open(attempts - 1)
							end, 500)
						else
							vim.notify("Туннель не поднялся :(", vim.log.levels.ERROR)
						end
					end

					vim.defer_fn(function()
						wait_and_open(10)
					end, 500)
				else
					vim.cmd("DBUIToggle")
				end
			end,
			desc = "Toggle DB UI (auto tunnel)",
		},
	},
	init = function()
		vim.g.db_ui_use_nerd_fonts = 1
		vim.g.db_ui_save_location = "~/.local/share/db_ui" -- где сохраняются запросы
		vim.g.db_ui_expand_query_results = 1
	end,
}
