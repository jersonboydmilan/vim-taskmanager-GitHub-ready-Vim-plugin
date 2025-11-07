" plugin/taskmanager.vim
if exists('g:loaded_taskmanager')
  finish
endif
let g:loaded_taskmanager = 1

command! -nargs=* AddTask call taskmanager#AddTask(<q-args>)
command! -nargs=0 TaskList call taskmanager#TaskList()
command! -nargs=1 Done call taskmanager#CompleteTask(<args>)


~
~
~
~










