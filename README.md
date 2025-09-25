# TMUX Uptime

`git clone https://github.com/temataro/tmux-uptime ~/.tmux/plugins`

Append this to your .tmux.conf
```
run-shell '~/.tmux/plugins/tmux-uptime/uptime.tmux'
```

Append this inside either your `set -g status-left` or `set -g status-right`
line

`#[default] uptime:#[fg=#81ffa1]#(uptime)`
