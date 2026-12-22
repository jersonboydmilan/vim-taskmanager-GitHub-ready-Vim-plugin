" Headless test suite. Run from the repository root:
"   vim -Nu NONE -i NONE -Es -S tests/run.vim
"   nvim --headless -u NONE -i NONE -S tests/run.vim
" Exits 0 when every test passes, 1 otherwise.

let s:root = fnamemodify(expand('<sfile>:p'), ':h:h')
let s:tmp = tempname()
call mkdir(s:tmp, 'p')
let $HOME = s:tmp
execute 'set runtimepath^=' . fnameescape(s:root)
let v:errors = []

" Loading the plugin must not raise anything (stray lines used to raise E33).
let v:errmsg = ''
runtime plugin/taskmanager.vim
call assert_equal('', v:errmsg, 'loading the plugin raised an error')
call assert_equal(2, exists(':AddTask'))
call assert_equal(2, exists(':TaskList'))
call assert_equal(2, exists(':Done'))

" With no configuration the file is ~/.vim_tasks, as the help says.
silent AddTask first task
call assert_equal(['- [ ] first task'], readfile(s:tmp . '/.vim_tasks'))

" A configured file in a directory that does not exist yet is created.
let g:taskmanager_file = s:tmp . '/nested/dir/tasks'
silent AddTask write the docs
silent AddTask ship it | with a pipe
call assert_equal(['- [ ] write the docs', '- [ ] ship it | with a pipe'], readfile(g:taskmanager_file))

" :Done marks by number and rejects what is not a valid number.
silent Done 2
call assert_equal(['- [ ] write the docs', '- [x] ship it | with a pipe'], readfile(g:taskmanager_file))
silent Done 9
silent Done foo
call assert_equal(['- [ ] write the docs', '- [x] ship it | with a pipe'], readfile(g:taskmanager_file))

" :TaskList shows exactly the tasks, numbered, and a second call refreshes rather than failing.
TaskList
call assert_equal('Tasks', bufname('%'))
call assert_equal(['- [ ] write the docs', '- [x] ship it | with a pipe'], getline(1, '$'))
call assert_true(&l:number)
silent AddTask third
let v:errmsg = ''
TaskList
call assert_equal('', v:errmsg, 'a second :TaskList raised an error')
call assert_equal(3, line('$'))
call assert_equal(1, len(filter(range(1, bufnr('$')), 'bufname(v:val) ==# "Tasks"')))

" An empty list says so.
let g:taskmanager_file = s:tmp . '/empty'
TaskList
call assert_equal(['(no tasks)'], getline(1, '$'))

if empty(v:errors)
  call writefile(['taskmanager: all tests passed'], '/dev/stdout')
  qa!
endif
call writefile(['taskmanager: ' . len(v:errors) . ' failure(s)'] + v:errors, '/dev/stderr')
cquit!
