augroup fswitch_au_group_kbk
    au!

    " The C/C++ rules used to be set automatically by the plugin, but were 
    " removed from more recent versions of the plugin for some reason.
    au BufEnter *.c        let b:fswitchdst = 'h'       | let b:fswitchlocs = 'reg:/src/include/ reg:|src|include/**| ifrel:|/src/|../include|'
    au BufEnter *.cc       let b:fswitchdst = 'hh'      | let b:fswitchlocs = 'reg:/src/include/ reg:|src|include/**| ifrel:|/src/|../include|'
    au BufEnter *.cpp      let b:fswitchdst = 'hpp h'   | let b:fswitchlocs = 'reg:/src/include/ reg:|src|include/**| ifrel:|/src/|../include|'
    au BufEnter *.cxx      let b:fswitchdst = 'hxx'     | let b:fswitchlocs = 'reg:/src/include/ reg:|src|include/**| ifrel:|/src/|../include|'
    au BufEnter *.C        let b:fswitchdst = 'H'       | let b:fswitchlocs = 'reg:/src/include/ reg:|src|include/**| ifrel:|/src/|../include|'
    au BufEnter *.m        let b:fswitchdst = 'h'       | let b:fswitchlocs = 'reg:/src/include/ reg:|src|include/**| ifrel:|/src/|../include|'
    au BufEnter *.h        let b:fswitchdst = 'c cpp m' | let b:fswitchlocs = 'reg:/include/src/ reg:/include.*/src/ ifrel:|/include/|../src|'
    au BufEnter *.hh       let b:fswitchdst = 'cc'      | let b:fswitchlocs = 'reg:/include/src/ reg:/include.*/src/ ifrel:|/include/|../src|'
    au BufEnter *.hpp      let b:fswitchdst = 'cpp'     | let b:fswitchlocs = 'reg:/include/src/ reg:/include.*/src/ ifrel:|/include/|../src|'
    au BufEnter *.hxx      let b:fswitchdst = 'cxx'     | let b:fswitchlocs = 'reg:/include/src/ reg:/include.*/src/ ifrel:|/include/|../src|'
    au BufEnter *.H        let b:fswitchdst = 'C'       | let b:fswitchlocs = 'reg:/include/src/ reg:/include.*/src/ ifrel:|/include/|../src|'

    " Switch between a test script and the test parameters, for tests written 
    " using Parametrize From File.
    au BufEnter test_*.py  let b:fswitchdst = 'nt'      | let b:fswitchlocs = '.'
    au BufEnter test_*.nt  let b:fswitchdst = 'py'      | let b:fswitchlocs = '.'
augroup END
