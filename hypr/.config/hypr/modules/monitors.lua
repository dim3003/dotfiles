-- ~/.config/hypr/modules/monitors.lua

local function hostname()
  local f = io.open("/etc/hostname", "r")
  if not f then return "" end
  local h = f:read("*l") or ""
  f:close()
  return h
end

local host = hostname()

if host == "desktop" then  -- change to your desktop's hostname
  -- BenQ on the left, Acer to its right
  hl.monitor({ output = "DP-1",     mode = "2560x1440@59.95", position = "0x0",    scale = 1 })
  hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@60",    position = "2560x0", scale = 1 })

elseif host == "bob" then  -- change to your laptop's hostname
  hl.monitor({ output = "eDP-1",    mode = "1920x1080@60", position = "0x0",    scale = 1.5 })
  -- eDP-1 is 1920/1.5 = 1280 logical px wide, so the external starts at 1280
  hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@60", position = "1280x0", scale = 1 })

else
  -- unknown machine: let Hyprland sort it out
  hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
end
