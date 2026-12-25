-- Wiki: https://wiki.hyprland.org/Configuring/Keywords/#executing

---@type boolean
local use_uwsm = os.getenv("UWSM_FINALIZE_VARNAMES") ~= nil;

---@type boolean
--- execute desktop entries that are located under XDG Autostart common paths.
--- this is set by default to adapt to the current session;
--- if the session is running on uwsm, `false`, or else, `true`.
--- you can also manually set this if you want :3
local autostart = not use_uwsm;

---@type table<string>
local commands = {
    "/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1";
    "systemctl enable --user gcr-ssh-agent.socket";
    "systemctl start --user gnome-keyring-daemon";
    "systemctl start --user hyprpaper";
    "systemctl start --user hyprsunset";
    "colorshell";
    "fcitx5";
    "wl-paste --type text --watch cliphist store";
    "wl-paste --type image --watch cliphist store";
};


hl.on("hyprland.start", function ()
    for _, cmd in ipairs(commands) do
        hl.exec_cmd(
            ((use_uwsm and not string.match(cmd, "^systemctl")) and
                "uwsm-app -- "
            or "") .. cmd
        );
    end

    if not autostart or (autostart and use_uwsm) then -- back off if uwsm is enabled, cuz it'll autostart stuff already
        return;
    end

    -- support xdg autostart (no uwsm)
    local dirs = {
        os.getenv("XDG_CONFIG_HOME") .. "/autostart",
        "/etc/xdg/autostart"
    };

    for _, dir in ipairs(dirs) do
        hl.exec_cmd("bash -c 'for entry in `find \"" .. dir .. "\" -type f -name \"*.desktop\"`; do gio launch $entry; done'");
    end
end);
