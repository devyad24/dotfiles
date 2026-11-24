return {
    "mason-org/mason.nvim",
    opts = {
	ensure_installed = {
	    "basedpyright",
	    "lua_ls"
	},
    },
    dependencies = {
	{
	    "mason-org/mason.nvim",
	    opts = {
		ui = {
		    icons = {
			package_installed = "✓",
			package_pending = "➜",
			package_uninstalled = "✗"
		    },
		},
	    },
	},
	"neovim/nvim-lspconfig"
    },
}
