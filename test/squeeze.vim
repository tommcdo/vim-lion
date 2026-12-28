" Run with nvim --headless -u NONE -i NONE -n -S test/squeeze.vim
set nocompatible
let g:lion_squeeze_spaces = 1
source plugin/lion.vim

call setline(1, ['a    = x    = 1', 'long = yy   = 2'])
call cursor(1, 8)
execute "normal \<C-v>j$gl="
call assert_equal(['a    = x  = 1', 'long = yy = 2'], getline(1, 2), 'visual block preserves prefix')

%delete _
call setline(1, ['a    = x    = A   = 1', 'long = yy   = B  = 2'])
call cursor(1, 8)
execute "normal \<C-v>j5lgl="
call assert_equal(['a    = x  = A   = 1', 'long = yy = B  = 2'], getline(1, 2), 'visual block preserves suffix')

%delete _
call setline(1, ['a    = x    = 1', 'long = yy   = 2'])
call cursor(1, 1)
normal glip2=
call assert_equal(['a    = x  = 1', 'long = yy = 2'], getline(1, 2), 'skipped occurrence is not squeezed')

%delete _
call setline(1, ['a  =  1', 'long  =   2'])
call cursor(1, 1)
normal glip=
call assert_equal(['a    =  1', 'long =   2'], getline(1, 2), 'normal right alignment')

%delete _
call setline(1, ['a=   1', 'long=   2'])
call cursor(1, 1)
normal gLip=
call assert_equal(['a=    1', 'long= 2'], getline(1, 2), 'normal left alignment')

%delete _
call setline(1, ['a  = b    = 1', 'long = cc  = 2', 'no   target'])
call cursor(1, 1)
normal 1glip=
call assert_equal(['a    = b    = 1', 'long = cc  = 2', 'no   target'], getline(1, 3), 'count and unmatched lines')

%delete _
call setline(1, ["\ta  = x    = 1", "\tlong = yy   = 2"])
call cursor(1, 1)
normal glip2=
call assert_equal(["\ta  = x    = 1", "\tlong = yy = 2"], getline(1, 2), 'tabs and skipped target')

%delete _
call setline(1, ['a  = x    = 1', 'long = yy   = 2'])
call cursor(1, 1)
normal Vjgl=
call assert_equal(['a    = x  = 1', 'long = yy = 2'], getline(1, 2), 'linewise visual multiple targets')

let g:lion_squeeze_spaces = 0
%delete _
call setline(1, ['a    = 1', 'long = 2'])
call cursor(1, 1)
normal glip=
call assert_equal(['a    = 1', 'long = 2'], getline(1, 2), 'disabled squeeze preserves spacing')

if !empty(v:errors)
  for err in v:errors | echomsg err | endfor
  cquit 1
endif
qa!
