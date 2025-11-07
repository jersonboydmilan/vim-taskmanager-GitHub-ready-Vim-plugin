function! taskmanager#_load() abort
  if filereadable(g:taskmanager_file)
    return readfile(g:taskmanager_file)
  endif
  return []
endfunction

function! taskmanager#_save(lines) abort
  call writefile(a:lines, g:taskmanager_file)
endfunction

function! taskmanager#TaskList() abort
  let l:lines = taskmanager#_load()
  new
  setlocal buftype=nofile bufhidden=wipe noswapfile
  file Tasks
  call append(0, l:lines)
  normal! gg
endfunction

function! taskmanager#AddTask(text) abort
  let l:lines = taskmanager#_load()
  call add(l:lines, '- [ ] ' . a:text)
  call taskmanager#_save(l:lines)
  echom "Added task: " . a:text
endfunction

function! taskmanager#CompleteTask(n) abort
  let l:lines = taskmanager#_load()
  let l:idx = a:n - 1
  if l:idx >= 0 && l:idx < len(l:lines)
    let l:lines[l:idx] = substitute(l:lines[l:idx], '\[ \]', '[x]', '')
    call taskmanager#_save(l:lines)
    echom "Done task " . a:n
  else
    echom "Invalid task number"
  endif
endfunction

