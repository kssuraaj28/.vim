let s:this_script_dir = fnamemodify(resolve(expand('<sfile>:p')), ':h')
let s:argument_file = s:this_script_dir . '/.argument'
let s:install_script = s:this_script_dir . '/install_tmux_cfg_new.sh'
let s:tmux_cfg_output = expand('~/.tmux.conf')

" .argument doubles as the "already set up" flag
if !filereadable(s:argument_file)
    call writefile([s:tmux_cfg_output],s:argument_file)
    " Quote for the shell and escape :! specials (%, #, !)
    let s:sanitized_script = shellescape(s:install_script, 1)
    execute '!' . s:sanitized_script . ' --safe'
    " v:shell_error holds the exit code of the last :! command (0 = success)
    if v:shell_error
        echom 'Tmux config setup failed. Run ' . s:install_script . ' manually.'
    endif
endif


let g:tmux_navigator_no_mappings = 1
