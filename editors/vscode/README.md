# Vise for VS Code / VSCodium

Syntax highlighting for Vise shaders (`.vise`): stages, `uniform`/`in`/`varying`/`out`, types,
built-in functions, `#include <ui>` functions, components like `.xyz`, numbers and comments.
Snippets: `shader`, `fn`, `for`.

It also adds the `$vise` problem matcher, so errors from `visec` show up in the editor.
Example `.vscode/tasks.json`:

```json
{
  "version": "2.0.0",
  "tasks": [
    {
      "label": "visec",
      "type": "shell",
      "command": "visec ${file}",
      "group": { "kind": "build", "isDefault": true },
      "problemMatcher": "$vise"
    }
  ]
}
```
