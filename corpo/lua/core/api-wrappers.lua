--- @class AutocmdArgs table
--- @field group string Name of the augroup
--- @field when string | string[] Events that trigger the autocmd
--- @field run function | string Callback function or command to execute
--- @field pattern? string | string[] Patterns/Filename to match (default: "*")
--- @field desc? string Description of the autocmd

--- Nvim Autocommands API wrapper
--- @param args AutocmdArgs
Crp.autocmd = function(args)
	assert(args.group ~= nil and args.group ~= "", "autocmd: group is required")
	assert(args.when ~= nil, "autocmd: events is required")
	assert(args.run ~= nil, "autocmd: callback or command is required")

	local group = vim.api.nvim_create_augroup("Corpo_" .. args.group, { clear = true })

	local events = type(args.when) == "string" and { args.when } or args.when

	local pattern = (function()
		local default = { "*" }

		if type(args.pattern) == "string" then
			return { args.pattern }
		end

		if type(args.pattern) == "table" then
			return args.pattern
		end

		return default
	end)()

	--- @type function | nil
	--- @diagnostic disable-next-line: assign-type-mismatch
	local callback = type(args.run) == "function" and args.run or nil
	--- @type string | nil
	--- @diagnostic disable-next-line: assign-type-mismatch
	local command = type(args.run) == "string" and args.run or nil

	vim.api.nvim_create_autocmd(events, {
		group = group,
		callback = callback,
		command = command,
		pattern = pattern,
	})
end

--- @class MapOpts table
--- @field mode? string
--- @field buffer? boolean
--- @field desc? string

--- Nvim Keymap API wrapper
--- @param lhs string
--- @param rhs string | function
--- @param opts MapOpts
Crp.map = function(lhs, rhs, opts)
	local options = {
		noremap = true,
		silent = true,
	}

	assert(lhs ~= nil and rhs ~= nil, "map: lhs and rhs are required")

	local mode = nil

	if opts then
		for k, v in pairs(opts) do
			if k == "mode" then
				mode = vim.split(v, "", { plain = true, trimempty = true })
			else
				options[k] = v
			end
		end
	end

	vim.keymap.set(mode or { "n" }, lhs, rhs, options)
end

-- Nvim User Command API wrapper
--- @class UsercmdArgs table
--- @field name string
--- @field callback fun(args: vim.api.keyset.create_user_command.command_args)

--- @param args UsercmdArgs
--- @param opts vim.api.keyset.user_command
Crp.usercmd = function(args, opts)
	vim.api.nvim_create_user_command(args.name, args.callback, opts)
end
