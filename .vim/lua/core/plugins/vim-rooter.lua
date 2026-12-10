-- automatically detect sensible root directory
return {
    'airblade/vim-rooter',
    -- don't echo "cwd: ..." on every directory change
    init = function() vim.g.rooter_silent_chdir = 1 end
}
