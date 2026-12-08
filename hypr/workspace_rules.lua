local MY_WEBAPPS = require("my_webapps")

local on_created_empty = {
	["6"] = {
		o.launch_webapp(MY_WEBAPPS.MY_CALENDAR),
		o.launch_webapp(MY_WEBAPPS.MY_EMAIL),
		o.launch_webapp(MY_WEBAPPS.MY_DIGITAL_WORKSPACE),
	},
	["special:scratchpad"] = {
		o.launch_webapp(MY_WEBAPPS.MY_MESSENGER),
		o.launch_webapp(MY_WEBAPPS.INSTAGRAM),
		o.launch_webapp(MY_WEBAPPS.TWITTER),
		o.launch_sole("Spotify", "spotify"),
	},
}

hl.workspace_rule({
	workspace = "special:scratchpad",
	layout = "scrolling",
})
hl.on("workspace.created", function(ws)
	if not ws or not ws.is_empty then
		return
	end

	local commands = on_created_empty[ws.name]
	if not commands then
		return
	end

	for _, cmd in ipairs(commands) do
		hl.exec_cmd(cmd, { workspace = ws.name .. " silent" })
	end
end)
