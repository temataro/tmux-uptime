# TMUX Uptime

A modified version of a nice tmux config addition from https://github.com/ctjhoa/tmux-cpu
All credit to @ctjhoa

`git clone https://github.com/temataro/tmux-uptime ~/.tmux/plugins`

Append this to your .tmux.conf
```
run-shell '~/.tmux/plugins/tmux-uptime/uptime.tmux'
```

Append this inside either your `set -g status-left` or `set -g status-right`
line

`#[default] uptime:#[fg=#81ffa1]#(uptime)`

eg.

```
set -g status-left '#[fg=green]#H #[fg=black]• #[fg=green,bright]#(uname -r | cut -c 1-6) uptime:#(uptime)'
```
