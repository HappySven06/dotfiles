local function setup(programs)

  local terminal = programs.terminal
  local fileManager = programs.fileManager
  local menu = programs.menu

---------------------
---- KEYBINDINGS ----
---------------------

  local mainMod = "SUPER" -- Sets "Windows" key as main modifier

  hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
  hl.bind(mainMod .. " + M", hl.dsp.exit())
  hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
  hl.bind(mainMod .. " + F", hl.dsp.window.float({ action = "toggle" }))
  hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
  hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())

  hl.bind(mainMod .. " + Q", hl.dsp.window.close())
  hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("vesktop"))
  hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd(terminal .. " bash -ic lazydocker"))
  hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("firefox"))
  hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("google-chrome-stable"))
  hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd(terminal .. " bash -ic lazysql"))
  hl.bind(mainMod .. " + H", hl.dsp.exec_cmd(terminal .. " bash -ic resterm"))
  hl.bind(mainMod .. " + O", hl.dsp.exec_cmd("obsidian"))

  hl.bind(mainMod .. " + U", hl.dsp.exec_cmd("moe.nyarchlinux.updater"))
  hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("moe.nyarchlinux.waifudownloader"))
  hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("moe.nyarchlinux.catgirldownloader"))

  hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd("wofi --show drun"))

  hl.bind(mainMod .. " + L", hl.dsp.global("happy:lock"))
  hl.bind(mainMod .. " + SHIFT + L", hl.dsp.global("happy:unlock"))

  hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
  hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
  hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
  hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

  hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.move({ direction = "l" }))
  hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "r" }))
  hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.move({ direction = "u" }))
  hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.move({ direction = "d" }))

  hl.bind(mainMod .. " + 1", hl.dsp.focus({ workspace = 1 }))
  hl.bind(mainMod .. " + 2", hl.dsp.focus({ workspace = 2 }))
  hl.bind(mainMod .. " + 3", hl.dsp.focus({ workspace = 3 }))
  hl.bind(mainMod .. " + 4", hl.dsp.focus({ workspace = 4 }))
  hl.bind(mainMod .. " + 5", hl.dsp.focus({ workspace = 5 }))
  hl.bind(mainMod .. " + 6", hl.dsp.focus({ workspace = 6 }))
  hl.bind(mainMod .. " + 7", hl.dsp.focus({ workspace = 7 }))
  hl.bind(mainMod .. " + 8", hl.dsp.focus({ workspace = 8 }))
  hl.bind(mainMod .. " + 9", hl.dsp.focus({ workspace = 9 }))
  hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }))

  hl.bind(mainMod .. " + SHIFT + 1", hl.dsp.window.move({ workspace = 1 }))
  hl.bind(mainMod .. " + SHIFT + 2", hl.dsp.window.move({ workspace = 2 }))
  hl.bind(mainMod .. " + SHIFT + 3", hl.dsp.window.move({ workspace = 3 }))
  hl.bind(mainMod .. " + SHIFT + 4", hl.dsp.window.move({ workspace = 4 }))
  hl.bind(mainMod .. " + SHIFT + 5", hl.dsp.window.move({ workspace = 5 }))
  hl.bind(mainMod .. " + SHIFT + 6", hl.dsp.window.move({ workspace = 6 }))
  hl.bind(mainMod .. " + SHIFT + 7", hl.dsp.window.move({ workspace = 7 }))
  hl.bind(mainMod .. " + SHIFT + 8", hl.dsp.window.move({ workspace = 8 }))
  hl.bind(mainMod .. " + SHIFT + 9", hl.dsp.window.move({ workspace = 9 }))
  hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))

  hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
  hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

  hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
  hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

  hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag())
  hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize())

  hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
  hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
  hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
  hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
  hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
  hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

  hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
  hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
  hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
  hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

  hl.bind("SUPER + CTRL + H", hl.dsp.window.resize({ x = -50, y = 0, relative = true }))
  hl.bind("SUPER + CTRL + L", hl.dsp.window.resize({ x = 50, y = 0, relative = true }))

end

return setup