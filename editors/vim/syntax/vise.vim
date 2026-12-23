" Podświetlanie składni Vise.
if exists('b:current_syntax')
  finish
endif

" ---------- słowa kluczowe ----------
syntax keyword viseRole         uniform varying in out const
syntax keyword viseStruct       struct nextgroup=viseTypeName skipwhite
syntax keyword viseConditional  if else
syntax keyword viseRepeat       for while
syntax keyword viseFlow         break continue return
syntax keyword viseDiscard      discard
syntax keyword viseBoolean      true false
syntax keyword viseType         void bool int float vec2 vec3 vec4 mat2 mat3 mat4 sampler2D
syntax keyword viseSystem       vise_position vise_resolution vise_frag_coord

" ---------- nazwy ----------
syntax match viseTypeName  '\h\w*' contained
syntax match viseUserType  '\<\u\w*\l\w*\>'
syntax match viseConstName '\<\u[A-Z0-9_]*\>'
syntax match viseCall      '\<\h\w*\ze\s*('
syntax match viseBuiltin   '\<\%(sin\|cos\|tan\|asin\|acos\|atan\|radians\|degrees\|exp\|exp2\|log\|log2\|sqrt\|inversesqrt\|sign\|floor\|ceil\|round\|fract\|abs\|mod\|pow\|step\|min\|max\|clamp\|mix\|smoothstep\|length\|distance\|dot\|normalize\|reflect\|refract\|cross\|transpose\|inverse\|texture\|textureSize\|pixels\)\ze\s*('
" funkcje z #include <ui>
syntax match viseUi        '\<\%(rounded_box\|circle\|coverage\|border\|shadow\|over\|fade\)\ze\s*('
" typ zapisany jak funkcja: `vec4(...)`
syntax match viseType      '\<\%(bool\|int\|float\|vec2\|vec3\|vec4\|mat2\|mat3\|mat4\|sampler2D\)\ze\s*('
syntax match viseStage     '\<\%(void\s\+\)\@<=\%(vertex\|fragment\)\ze\s*('
syntax match viseSwizzle   '\.\zs\%([xyzw]\{1,4}\|[rgba]\{1,4}\|[stpq]\{1,4}\)\>'

" ---------- liczby ----------
syntax match viseNumber '\<\d\+\>'
syntax match viseFloat  '\<\d\+\.\d*\%([eE][+-]\=\d\+\)\=[fF]\='
syntax match viseFloat  '\%(\w\)\@<!\.\d\+\%([eE][+-]\=\d\+\)\=[fF]\='
syntax match viseFloat  '\<\d\+[eE][+-]\=\d\+[fF]\=\>'

" ---------- operatory i dyrektywy ----------
syntax match viseOperator  '[-+*/%=<>!?:&|^]'
syntax match viseDirective '#\h\w*'
syntax match viseVersion   '#version\s\+vise\s\+\d\+' contains=viseDirective,viseNumber
syntax match viseInclude   '#include\s*\%("[^"]*"\|<[^>]*>\)' contains=viseDirective,viseHeader
syntax match viseHeader    '"[^"]*"\|<[^>]*>' contained

" ---------- komentarze ----------
syntax keyword viseTodo TODO FIXME XXX NOTE contained
syntax region viseComment start='//' end='$' contains=viseTodo,@Spell
syntax region viseComment start='/\*' end='\*/' contains=viseTodo,@Spell

" ---------- kolory ----------
highlight default link viseRole         StorageClass
highlight default link viseStruct       Structure
highlight default link viseConditional  Conditional
highlight default link viseRepeat       Repeat
highlight default link viseFlow         Statement
highlight default link viseDiscard      Exception
highlight default link viseBoolean      Boolean
highlight default link viseType         Type
highlight default link viseSystem       Special
highlight default link viseTypeName     Type
highlight default link viseUserType     Type
highlight default link viseConstName    Constant
highlight default link viseCall         Function
highlight default link viseBuiltin      Function
highlight default link viseUi           Function
highlight default link viseStage        Keyword
highlight default link viseSwizzle      Identifier
highlight default link viseNumber       Number
highlight default link viseFloat        Float
highlight default link viseOperator     Operator
highlight default link viseDirective    PreProc
highlight default link viseVersion      PreProc
highlight default link viseInclude      PreProc
highlight default link viseHeader       String
highlight default link viseTodo         Todo
highlight default link viseComment      Comment

let b:current_syntax = 'vise'
