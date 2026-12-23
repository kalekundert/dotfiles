" Use the structure of the markup to create folds.
setlocal foldmethod=expr
setlocal foldexpr=TomlFoldExpressionCaller()
setlocal foldtext=TomlFoldTextCaller()

function! TomlFoldExpression(lnum)  " {{{1

    " The purpose of this function is to decide how the given line should be 
    " folded.  There are three possible outcomes: open a new fold, close the 
    " existing fold, or don't change anything.
    "
    " The code decides where to open new folds by looking for blocks of 
    " 'top-level' (i.e. unindented) text.  If the block contains a particular 
    " pattern --- e.g. '{' for function definitions --- the first line in that 
    " block set as the beginning of the fold.
    "
    " The code decides where close folds by looking for blank lines.  If the 
    " line above that blank line is part of a top-level block, the current fold 
    " is closed.  (This does lead to a few cases where we try to close a fold 
    " that doesn't exist, but fortunately vim handles this gracefully.)
    " 
    " If neither of the above to conditions are met, the fold level is simply 
    " maintained.

    let table_pattern = '^[[^\[].*\]\s*$'
    let table_array_pattern = '^\[\[.*\]\]\s*$'
    let blank_pattern = '^\s*$'

    let line = getline(a:lnum)
    let next_line = getline(a:lnum + 1)

    " When a blank line is found, decide if it should be used to close a fold 
    " by investigating the previous line.  If the previous line is part of a 
    " top-level block, close the fold.

    if line =~ blank_pattern && next_line =~ blank_pattern
          return '<1'
    endif

    " Open new folds for tables and table arrays
    " Since folds can only open on unindented lines, we can immediately ignore 
    " any line that doesn't begin with whitespace.

    if line =~ table_pattern
        return '>1'
    endif
    if line =~ table_array_pattern
        return '>1'
    endif

    " If none of the above criteria were met, keep the fold level the same as
    " it was on the previous line.  See `:help fold-expr' for the meaning of
    " the return strings.

    return '='

endfunction

function! TomlFoldText(foldstart, foldend)    " {{{1
    let title = getline(a:foldstart)
    let flags = []

    " Format a succinct fold message.  The title is stripped of whitespace and 
    " truncated, if it is too long to fit on the screen.  The total number of 
    " folded lines are added as an extra tag, and all the flags are wrapped in 
    " parenthesis.

    let flags = add(flags, 1 + a:foldend - a:foldstart)
    let status = ' (' . join(flags, ') (') . ')'
    let cutoff = &columns - strlen(status)

    if strlen(title) >= cutoff
        let title = title[0:cutoff - 4] . '...'
        let padding = ''
    else
        let padding = cutoff - strlen(title) - 1
        let padding = ' ' . repeat(' ', padding)
    endif

    return title . padding . status

endfunction

function! TomlFoldExpressionCaller()  " {{{1
    return TomlFoldExpression(v:lnum)
endfunction

function! TomlFoldTextCaller()    " {{{1
    return TomlFoldText(v:foldstart, v:foldend)
endfunction     " }}}1
