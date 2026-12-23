function! g:CoiledSnakeConfigureFold(fold)
    if a:fold.type == 'struct'
        let a:fold.max_indent = -1
        let a:fold.max_level = -1

        if a:fold.indent == 0
            let a:fold.min_lines = 2
        elseif a:fold.opening_line.text =~# '\(byoc\|appcli\).*param\|__config__\|group_by\|merge_by\|assert'
            let a:fold.min_lines = 2
        endif
    endif
endfunction
