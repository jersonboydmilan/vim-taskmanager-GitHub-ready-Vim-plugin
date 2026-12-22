# vim-taskmanager

A small Vim and Neovim plugin that keeps a Markdown-style task list in a plain
text file.

```vim
:AddTask write the release notes    " appends "- [ ] write the release notes"
:TaskList                           " opens the list, numbered
:Done 1                             " marks task 1 as "- [x]"
```

## Install

With [vim-plug](https://github.com/junegunn/vim-plug):

```vim
Plug 'jersonboydmilan/vim-taskmanager-GitHub-ready-Vim-plugin'
```

Or with Vim's built-in packages:

```bash
git clone https://github.com/jersonboydmilan/vim-taskmanager-GitHub-ready-Vim-plugin \
  ~/.vim/pack/plugins/start/vim-taskmanager
```

Then `:helptags ALL` and `:help taskmanager`.

## Configuration

Tasks are stored in `~/.vim_tasks` unless you set `g:taskmanager_file`;
missing directories are created on first save. See
[`examples/init.vim`](examples/init.vim):

```vim
let g:taskmanager_file = expand('~/.local/share/vim_tasks')
nnoremap <leader>tt :TaskList<CR>
```

## Tests

```bash
vim -Nu NONE -i NONE -Es -S tests/run.vim
nvim --headless -u NONE -i NONE -S tests/run.vim
```

CI runs both on every push and pull request.

## License

See [LICENSE](LICENSE).
