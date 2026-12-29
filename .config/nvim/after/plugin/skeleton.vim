autocmd BufNewFile .clang-format exe '0r' stdpath('config') .. '/templates/clang-format.yaml' | setlocal modified
autocmd BufNewFile compile_flags.txt exe '0r' stdpath('config') .. '/templates/compile_flags.txt' | setlocal modified
autocmd BufNewFile .ocamlformat exe '0r' stdpath('config') .. '/templates/.ocamlformat' | setlocal modified
