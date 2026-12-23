#!/usr/bin/env bash
# Każdy plik w errors/ ma błąd opisany w pierwszej linii: `// expect: KOD początek komunikatu`.
#   tests/errors.sh [ścieżka do visec]
set -euo pipefail

visec="${1:-visec}"
cd "$(dirname "${BASH_SOURCE[0]}")/errors"
failed=0
for file in *.vise; do
    expected="$(sed -n '1s|^// expect: \(V[0-9]*\) |error[\1]: |p' "$file")"
    if output="$("$visec" --check "$file" 2>&1)"; then
        echo "$file: FAIL, no error"
        failed=1
    elif [[ "$output" != "$expected"* ]]; then
        printf '%s: FAIL\n  expected: %s\n  found:    %s\n' "$file" "$expected" "${output%%$'\n'*}"
        failed=1
    fi
done
[ "$failed" = 0 ] && echo "errors: all ok"
exit "$failed"
