local colors = require("conf.colors")
local util = require("conf.utils.color-opacity")

local activeBorderColor = util.colorWithOpacity(colors.color9, 0.4)
local inactiveBorderColor = util.colorWithOpacity(colors.background, 0.4)
--
-- Look and feel
hl.config({
  general = {
    layout = "dwindle",

    gaps_in = 3,
    gaps_out = 8,
    border_size = 2,

    col = {
      active_border = activeBorderColor,
      inactive_border = inactiveBorderColor,
    }
  },
  decoration = {
    rounding = 16,
    active_opacity = 1.0,
    inactive_opacity = 0.85,
    fullscreen_opacity = 1.0,
    dim_special = 0,

    blur = {
      enabled = true,
      variant = "kawase",

      size = 4,
      passes = 4,
      brightness = 1,
      contrast = 2,
      noise = 0.01,
      vibrancy = 0.16,
      vibrancy_darkness = 0.16,

      new_optimizations = true,
      ignore_opacity = true,
      special = false,
      popups = true,
      popups_ignorealpha = 0.2,

      acrylic = {
        aberration = 0.25,
        bulb = 48,
        clarity = 1,
        refraction = 48,
        tint = "rgba(176, 239, 245, 240)",
      }
    },

    shadow = {
      enabled = true,
      range = 32,
      render_power = 2,
      color = "rgba(0, 0, 0, 125)",
    },
  },

  animations = {
    enabled = true,
    workspace_wraparound = false
  }
})
