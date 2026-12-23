" Wcięcia w Vise: jak w C.
if exists('b:did_indent')
  finish
endif
let b:did_indent = 1

setlocal cindent
" bez specjalnego traktowania etykiet i deklaracji typu z C
setlocal cinoptions=L0,:0,l1,g0,N0,(s,m1,j1,J1
setlocal cinkeys=0{,0},0),0],!^F,o,O,e
setlocal indentkeys=0{,0},0),0],!^F,o,O,e

let b:undo_indent = 'setlocal cindent< cinoptions< cinkeys< indentkeys<'
