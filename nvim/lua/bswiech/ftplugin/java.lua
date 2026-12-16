local jdtls = require("jdtls")
local jdtls_setup = require("jdtls.setup")

-- Locate the actual project root, not just the current working directory.
local root_dir = jdtls_setup.find_root({
	"mvnw",
	"gradlew",
	"pom.xml",
	"build.gradle",
	"build.gradle.kts",
	"settings.gradle",
	"settings.gradle.kts",
	".git",
})

if not root_dir then
	return
end

-- Keep separate, persistent workspaces for each project.
local project_name = vim.fn.fnamemodify(root_dir, ":p:h:t")
local workspace_dir = vim.fn.stdpath("data") .. "/jdtls-workspaces/" .. project_name

vim.fn.mkdir(workspace_dir, "p")

-- Mason-managed JDTLS installation.
local mason_jdtls = vim.fn.stdpath("data") .. "/mason/packages/jdtls"

local launcher = vim.fn.glob(mason_jdtls .. "/plugins/org.eclipse.equinox.launcher_*.jar")

local os_config = vim.fn.has("mac") == 1 and "mac" or (vim.fn.has("win32") == 1 and "win" or "linux")

local config = {
	cmd = {
		"java",
		"-Declipse.application=org.eclipse.jdt.ls.core.id1",
		"-Dosgi.bundles.defaultStartLevel=4",
		"-Declipse.product=org.eclipse.jdt.ls.core.product",
		"-Dlog.protocol=true",
		"-Dlog.level=INFO",
		"-Xms256m",
		"-Xmx1G",
		"--add-modules=ALL-SYSTEM",
		"--add-opens",
		"java.base/java.util=ALL-UNNAMED",
		"--add-opens",
		"java.base/java.lang=ALL-UNNAMED",
		"-jar",
		launcher,
		"-configuration",
		mason_jdtls .. "/config_" .. os_config,
		"-data",
		workspace_dir,
	},

	root_dir = root_dir,

	settings = {
		java = {
			eclipse = {
				downloadSources = true,
			},

			configuration = {
				updateBuildConfiguration = "interactive",
			},

			maven = {
				downloadSources = true,
			},

			implementationsCodeLens = {
				enabled = true,
			},

			referencesCodeLens = {
				enabled = true,
			},

			signatureHelp = {
				enabled = true,
			},

			contentProvider = {
				preferred = "fernflower",
			},

			completion = {
				favoriteStaticMembers = {
					"org.junit.Assert.*",
					"org.junit.jupiter.api.Assertions.*",
					"org.mockito.Mockito.*",
				},
			},

			sources = {
				organizeImports = {
					starThreshold = 9999,
					staticStarThreshold = 9999,
				},
			},
		},
	},

	init_options = {
		bundles = {},
	},
}

-- Java-specific keymaps.
local opts = { buffer = true, silent = true }

vim.keymap.set("n", "<leader>Jo", jdtls.organize_imports, opts)
vim.keymap.set("n", "<leader>Jv", jdtls.extract_variable, opts)
vim.keymap.set("n", "<leader>Jc", jdtls.extract_constant, opts)
vim.keymap.set("n", "<leader>Jt", jdtls.test_nearest_method, opts)
vim.keymap.set("n", "<leader>JT", jdtls.test_class, opts)

jdtls.start_or_attach(config)
