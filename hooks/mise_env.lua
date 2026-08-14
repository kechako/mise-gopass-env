local cmd = require("cmd")
local log = require("log")

local function get_gopass_secret(gopass_bin, path)
    local ok, output = pcall(function()
      return cmd.exec(gopass_bin .. " show -o " .. path)
    end)
    if not ok then
      log.warning(gopass_bin .. " show -o " .. path .. " failed: " .. tostring(output))
      return nil
    end

    return output
end

function PLUGIN:MiseEnv(ctx)
  local gopass_bin = ctx.options.gopass_bin or "gopass"

	local env_vars = {}
  for key, value in pairs(ctx.options) do
    if key ~= "gopass_bin" then
      local secret = get_gopass_secret(gopass_bin, value)
      if secret then
        table.insert(env_vars, {
          key = key,
          value = secret,
        })
      end
    end
  end

	return {
    cacheable = false,
    env = env_vars,
  }
end
