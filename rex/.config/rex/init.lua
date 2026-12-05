-- Rex config, ported from Herdr app (~/.config/herdr-app/keys.json).
-- kitty is no longer used as a source.
-- Herdr "space" = Rex session, "tab" = tab, "pane" = pane.
-- Not ported (no Rex counterpart): agent.next/prev (cmd+] / cmd+[),
-- layout.switch (cmd+shift+l), app.help (cmd+/), space.select by number (ctrl+1..9),
-- terminal.paste_image (ctrl+v).

-- App
rex.bind("cmd+shift+p", "client.palette.toggle")
rex.bind("cmd+,", "client.settings")
rex.bind("cmd+p", "session.switch")
rex.bind("cmd+b", "client.sidebar.toggle")

-- Font size (Herdr zoom)
rex.bind("cmd+=", "client.font.increase")
rex.bind("cmd+shift+=", "client.font.increase")
rex.bind("cmd+-", "client.font.decrease")
rex.bind("cmd+0", "client.font.reset")

-- Spaces -> sessions
rex.bind("cmd+n", "session.new")
rex.bind("cmd+alt+]", "session.next")
rex.bind("cmd+alt+[", "session.previous")
rex.bind("shift+f2", "session.rename")

-- Tabs
rex.bind("cmd+t", "client.tab.new")
rex.bind("cmd+w", "client.tab.close")
rex.bind("ctrl+tab", "client.tab.next")
rex.bind("ctrl+shift+tab", "client.tab.previous")
rex.bind("cmd+shift+]", "client.tab.next")
rex.bind("cmd+shift+[", "client.tab.previous")
rex.bind("f2", "client.tab.rename")
for i = 1, 9 do
  rex.bind("cmd+" .. i, "client.tab.goto", { index = i })
end

-- Panes
rex.bind("cmd+d", "pane.split.right")
rex.bind("cmd+shift+d", "pane.split.down")
rex.bind("cmd+shift+w", "pane.close")
rex.bind("cmd+shift+enter", "pane.zoom")
for _, dir in ipairs({ "left", "right", "up", "down" }) do
  rex.bind("cmd+alt+" .. dir, "pane.focus." .. dir)
  rex.bind("cmd+alt+shift+" .. dir, "pane.move." .. dir)
end

-- Terminal
rex.bind("cmd+f", "client.find.open")
rex.bind("alt+left", "pane.send_key", { key = "alt+b" })      -- word back
rex.bind("alt+right", "pane.send_key", { key = "alt+f" })     -- word forward
rex.bind("alt+backspace", "pane.send_key", { key = "ctrl+w" }) -- delete word
rex.bind("cmd+left", "pane.send_key", { key = "ctrl+a" })     -- line start
rex.bind("cmd+right", "pane.send_key", { key = "ctrl+e" })    -- line end
rex.bind("cmd+backspace", "pane.send_key", { key = "ctrl+u" }) -- delete line
