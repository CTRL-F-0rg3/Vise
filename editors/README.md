# Wtyczki Vise do edytorów

`editors/install.sh` instaluje wtyczki do wszystkich edytorów, które są w systemie; `--link` robi
dowiązania zamiast kopii (vim, Neovim), `--uninstall` usuwa wszystko.

| katalog | edytor | co daje |
|---|---|---|
| `vscode/` | VS Code, VSCodium, Code - OSS | kolory, wcięcia, szablony `shader`, `fn`, `for`, ikona imadła, błędy `$vise` |
| `vim/` | vim, Neovim, LazyVim | kolory, wcięcia, komentarze, `:make` uruchamia `visec` |

LazyVim nie ładuje zwykłych pakietów, więc skrypt dopisuje `~/.config/nvim/lua/plugins/vise.lua`.

Ikony w VS Code: `vscode/icons/vise-file.svg` (pliki `.vise`, gdy motyw ikon nie ma własnej)
i `vise-logo.svg` → `vise-logo.png` (rozszerzenie:
`rsvg-convert -w 128 vise-logo.svg -o vise-logo.png`). W terminalu ikona musi być znakiem
z czcionki, a Nerd Font nie ma imadła, więc LazyVim pokazuje dwie dociskające się szczęki
(U+F084C).
