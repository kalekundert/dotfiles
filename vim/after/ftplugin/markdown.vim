" vim-markdown's MarkdownFold() treats the closing '---' of a YAML front
" matter block as a setext-style level 2 heading underline, which creates a
" bogus fold.  Work around this by excluding the front matter from folding.

if !get(g:, 'markdown_folding', 0) || !exists('*MarkdownFold')
    finish
endif

" Only look for the end of the front matter in the first 100 lines, so that an
" unterminated block doesn't make this quadratic on large files.
let s:max_front_matter_lines = 100

function! s:FrontMatterEnd() abort
    if getline(1) !~# '^---\s*$'
        return 0
    endif
    for lnum in range(2, min([line('$'), s:max_front_matter_lines]))
        if getline(lnum) =~# '^\(---\|\.\.\.\)\s*$'
            return lnum
        endif
    endfor
    return 0
endfunction

function! MarkdownFoldSkipFrontMatter() abort
    if v:lnum <= s:max_front_matter_lines && v:lnum <= s:FrontMatterEnd()
        return 0
    endif
    return MarkdownFold()
endfunction

setlocal foldexpr=MarkdownFoldSkipFrontMatter()
