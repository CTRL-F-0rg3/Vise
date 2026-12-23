# Vise

Język shaderów i biblioteka rysowania dla KosixOS, pisane w xore. Shader wygląda jak w OpenGL,
a kompilator `visec` zamienia go na moduł xore, więc zła nazwa albo zły typ to błąd kompilacji.

```text
tlo.vise --> visec --> tlo.xro --> xore --> program --> workshop-gate --> ekran
```

```glsl
#version vise 1

uniform vec4 top;
uniform vec4 bottom;

in vec2 position;
in vec2 uv;
varying vec2 v_uv;
out vec4 frag;

void vertex() {
    v_uv = uv;
    vise_position = vec4(position, 0.0, 1.0);
}

void fragment() {
    frag = mix(top, bottom, v_uv.y);
}
```

```xore
let mut ctx : Context = vise::open(screen);
let mut shader : Tlo = tlo::shader();
shader.top = vec4(0.12, 0.12, 0.18, 1.0);
shader.bottom = vec4(0.55, 0.36, 0.96, 1.0);
shader.draw(ctx, corners);
ctx.show();
```

Pełny opis języka i biblioteki: `docs/manual/vise.md` w repozytorium KosixOS. Poprzednia wersja
(Rust) leży tam w `userspace/archiwe/vise`.

## Budowanie i testy

```sh
just build      # build/visec dla tego komputera
just test       # język, błędy kompilatora, rysowanie w pamięci
just editors    # kolory i ikona dla VS Code, vim i LazyVim
```

Potrzebne są `xore` i biblioteki z KosixOS; poza jego katalogiem ustaw `KOSIX=/ścieżka/do/KosixOS`.
W KosixOS `just xore` sam kompiluje `shaders/*.vise` każdego projektu przed jego zbudowaniem.

## Kompilator

| plik | rola |
|---|---|
| `vise.xore` | program `visec`: opcje i kolejność etapów |
| `source.xro` | pliki, `#include <...>` i wypisywanie błędów |
| `lexer.xro` | tekst na tokeny, `#version` i `#include` |
| `syntax.xro`, `parser.xro` | drzewo programu i tokeny na drzewo |
| `types.xro`, `builtins.xro`, `names.xro` | typy, tabela funkcji wbudowanych, nazwy zastrzeżone |
| `check.xro`, `check/` | nazwy, typy i to, czego wolno używać w którym etapie |
| `generate.xro`, `generate/` | sprawdzony program na moduł xore |

Backend dla prawdziwego GPU to drugi generator obok `generate`: dostaje to samo drzewo i te same
typy z `check`.

## Biblioteka `lib/vise/`

| plik | rola |
|---|---|
| `lib.xro` | `vise::open`, `vise::open_buffer` |
| `context.xro` | obraz i stan rysowania: mieszanie, głębia, przycinanie |
| `vector.xro`, `transform.xro` | wektory, macierze, kamera |
| `texture.xro` | obrazy dla `sampler2D` |
| `builtin.xro` | funkcje wbudowane języka |
| `raster.xro`, `color.xro` | trójkąty na piksele, kolor na piksel |
| `target/` | dokąd się rysuje; tylko `target/gate.xro` zna workshop-gate |
| `include/ui.vise` | `#include <ui>`: zaokrąglone rogi, ramki, cienie |

## Plan

`scene/`, `paint/`, `text/`, `image/` i `settings/` to na razie sama struktura: każdy plik ma opis
swojej roli, a kodu nie ma. Czcionki i limity będą pochodzić z `config/vise.json`.
