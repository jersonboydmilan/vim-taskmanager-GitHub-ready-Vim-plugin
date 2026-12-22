" autoload/taskmanager.vim

" The task file: g:taskmanager_file if set, otherwise ~/.vim_tasks.
function! taskmanager#_file() abort
  return expand(get(g:, 'taskmanager_file', '~/.vim_tasks'))
endfunction

function! taskmanager#_load() abort
  let l:file = taskmanager#_file()
  if filereadable(l:file)
    return readfile(l:file)
  endif
  return []
endfunction

function! taskmanager#_save(lines) abort
  let l:file = taskmanager#_file()
  let l:dir = fnamemodify(l:file, ':h')
  if !isdirectory(l:dir)
    call mkdir(l:dir, 'p')
  endif
  call writefile(a:lines, l:file)
endfunction

function! taskmanager#TaskList() abort
  let l:lines = taskmanager#_load()
  " Reuse the window if the list is already open, so :TaskList refreshes it.
  let l:existing = bufwinnr('^Tasks$')
  if l:existing > 0
    execute l:existing . 'wincmd w'
  else
    new
    setlocal buftype=nofile bufhidden=wipe noswapfile
    file Tasks
  endif
  " Line numbers match the numbers :Done takes.
  setlocal modifiable number
  silent %delete _
  call setline(1, empty(l:lines) ? ['(no tasks)'] : l:lines)
  setlocal nomodifiable
  normal! gg
endfunction

function! taskmanager#AddTask(text) abort
  let l:lines = taskmanager#_load()
  call add(l:lines, '- [ ] ' . a:text)
  call taskmanager#_save(l:lines)
  echom 'Added task ' . len(l:lines) . ': ' . a:text
endfunction

function! taskmanager#CompleteTask(n) abort
  if a:n !~# '^\s*\d\+\s*$'
    echohl ErrorMsg | echom 'Done: expected a task number, got "' . a:n . '"' | echohl None
    return
  endif
  let l:lines = taskmanager#_load()
  let l:idx = str2nr(a:n) - 1
  if l:idx >= 0 && l:idx < len(l:lines)
    let l:lines[l:idx] = substitute(l:lines[l:idx], '\[ \]', '[x]', '')
    call taskmanager#_save(l:lines)
    echom 'Done task ' . (l:idx + 1)
  else
    echohl ErrorMsg | echom 'Done: no task ' . a:n . ' (there are ' . len(l:lines) . ')' | echohl None
  endif
endfunction
