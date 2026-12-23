" :make dla Vise — `visec <plik>`; błędy w formacie
"   error[V0300]: unknown name
"   --> shaders/tlo.vise:2:19
if exists('current_compiler')
  finish
endif
let current_compiler = 'vise'

if exists(':CompilerSet') != 2
  command -nargs=* CompilerSet setlocal <args>
endif

CompilerSet makeprg=visec\ %:S
CompilerSet errorformat=
      \%Eerror[%[A-Z0-9]%#]:\ %m,
      \%Eerror:\ %m,
      \%C%*\\s-->\ %f:%l:%c,
      \%-C%.%#,
      \%-G%.%#
