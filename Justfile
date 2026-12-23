# W KosixOS biblioteki leżą obok; samodzielnie wskaż je przez KOSIX.
kosix := env("KOSIX", justfile_directory() / "../..")
export XORE_PATH := justfile_directory() / "lib:" + kosix / "userspace/workshop-gate/lib:" + kosix / "userspace/xore/lib"
visec := justfile_directory() / "build/visec"

default: build

# Kompilator visec dla tego komputera.
build:
    xore build vise.xore --name visec --out-dir build

# Testy języka, błędów kompilatora i rysowania w pamięci. Nie potrzebują ekranu.
test: build
    tests/errors.sh {{visec}}
    {{visec}} tests/shaders/*.vise
    xore run tests/main.xore --name vise-test --out-dir build

# Kolory i ikona dla VS Code, vim i LazyVim.
editors:
    editors/install.sh
