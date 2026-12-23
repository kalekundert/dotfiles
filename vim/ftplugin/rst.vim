" Only do this when not done yet for this buffer
if exists("b:did_ftplugin")
  finish
endif
let b:did_ftplugin = 1

" Enable spell checking.
setlocal spell

" Turn on automatic formatting.
setlocal formatoptions+=a

" Set the indent to line up nicely with the directives.
setlocal tabstop=2
setlocal softtabstop=2
setlocal shiftwidth=2

" Use the structure of the code to create folds. 
setlocal foldmethod=expr
setlocal foldexpr=RestFoldExpression()
setlocal foldtext=RestFoldText()

let s:empty_line = '^\s*$'
let s:title_line = '^\S.*$'
let s:h1_underline = '^=\+$'
let s:h2_underline = '^-\+$'
let s:h3_underline = '^\~\+$'
let s:ref_label = '^\.\. _.*:\s*$'
let s:comment_begin = '<!--\s*$'
let s:comment_end = '-->'

function! RestFoldExpression() " {{{1

    let lines = {
    \       '-2' : getline(v:lnum - 2),
    \       '-1' : getline(v:lnum - 1),
    \        '0' : getline(v:lnum + 0),
    \        '1' : getline(v:lnum + 1),
    \        '2' : getline(v:lnum + 2),
    \        '3' : getline(v:lnum + 3) }

    let file_length = line('$')
    let screen_height = winheight(0)
    let file_length = 10
    let screen_height = 1

    " If the file is short, don't fold anything.
    if file_length < screen_height
        return 0
    endif
    
    " Match the beginning of a table.
    "elseif  
    "\   (lines['-1'] =~ empty_line) &&
    "\   (lines[ '0'] =~ double_underline) &&
    "\   (lines[ '1'] =~ title_line) &&
    "\   (lines[ '2'] =~ double_underline)

    "    return 'a1'

    let sections = {
    \   s:h1_underline: '>1',
    \   s:h2_underline: '>2',
    \   s:h3_underline: '>3',
    \}

    for item in items(sections)
      let underline = item[0]
      let fold_level = item[1]

      if
      \   (lines['-2'] !~ s:ref_label) &&
      \   (lines['-1'] =~ s:empty_line) &&
      \   (lines[ '0'] =~ s:title_line) &&
      \   (lines[ '1'] =~ underline)

          return fold_level

      endif

      if
      \   (lines['-1'] =~ s:empty_line) &&
      \   (lines[ '0'] =~ s:ref_label) &&
      \   (lines[ '1'] =~ s:empty_line) &&
      \   (lines[ '2'] =~ s:title_line) &&
      \   (lines[ '3'] =~ underline)

          return fold_level

      endif
    endfor

    if (lines['0'] =~ s:comment_begin)
      return 'a1'
    endif
    
    if (lines['0'] =~ s:comment_end)
      return 's1'
    endif
    

    " Match the end of a table.
    "elseif
    "\   (lines['-1'] !~ s:empty_line) &&
    "\   (lines[ '0'] =~ s:double_underline) &&
    "\   (lines[ '1'] =~ s:empty_line)

    "    return 's1'

    " Decrease the fold level.
    if
    \   (lines[ '0'] =~ s:empty_line) &&
    \   (lines[ '1'] =~ s:empty_line)

        return 's1'

    endif

    " Otherwise maintain the current fold level.
    return '='

endfunction

function! RestFoldText() " {{{1

    let text = getline(v:foldstart)
    let offset = 0
    let dots = '┄'

    " Find the line with the title.  We might have to skip some uninteresting 
    " lines, e.g. overlines or reference labels.
    while 
    \ (text =~ s:empty_line) || 
    \ (text =~ s:h1_underline) ||
    \ (text =~ s:ref_label) ||
    \ (text =~ s:comment_begin)
        let offset += 1
        let text = getline(v:foldstart + offset)
    endwhile

    " Indent the section titles for minor sections.
    let underline = getline(v:foldstart + offset + 1)

    if underline =~ '^[- ]\+$'
        let text = repeat(dots, 2) . ' ' . text
    endif

    " Remove any part of the title that appears after two spaces?  I think I 
    " did this to better handle table headers, but I'm not sure.
    "
    " 2024/07/03: Commenting this out because it interferes with comment folds.  
    " If at some point I want to uncomment it again, hopefully I can consider 
    " both use-cases and figure out what to do.
    "
    "let text = substitute(text, '  .*$', '', '')

    " Count the number of lines in the fold.
    let lines = 1 + v:foldend - v:foldstart
    let lines = ' (' . lines . ')'

    " Truncate long titles.
    let cutoff = &columns - strchars(lines)

    if strchars(text) >= cutoff
        let text = text[0:cutoff - 4] . '...'
        let padding = ''
    else
        let padding = cutoff - strchars(text) - 1
        let padding = ' ' . repeat(dots, padding)
    endif

    return text . padding . lines

endfunction

" }}}1
