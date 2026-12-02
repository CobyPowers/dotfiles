if exists("b:current_syntax")
  finish
endif

set iskeyword=a-z,A-Z,-,*,_,!,@
syntax keyword imiTodos TODO XXX FIXME NOTE

" Language keywords
syntax keyword imiKeywords fn for while if

" Comments
syntax region imiCommentLine start="\#" end="$" contains=imiTodos

" String literals
syntax region imiString start=/\v"/ skip=/\v\\./ end=/\v"/ contains=imiEscapes

" Char literals
syntax region imiChar start=/\v'/ skip=/\v\\./ end=/\v'/ contains=imiEscapes

" Escape literals \n, \r, ....
syntax match imiEscapes display contained "\\[nr\"']"

" Number literals
syntax region imiNumber start=/[\s\(\)\[\]]\d/ skip=/\d/ end=/[\s\(\)\[\],]/

" Type names the compiler recognizes
syntax keyword imiTypeNames string char integer float bool list object null
" Set highlights
highlight default link imiTodos Todo
highlight default link imiKeywords Keyword
highlight default link imiCommentLine Comment
highlight default link imiString String
highlight default link imiNumber Number
highlight default link imiTypeNames Type
highlight default link imiChar Character
highlight default link imiEscapes SpecialChar

let b:current_syntax = "imi"
