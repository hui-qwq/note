param([string]$m = "update " + (Get-Date -Format "MM-dd HH:mm"))
git add -A
git commit -m $m
git push https://github.com/hui-qwq/note master