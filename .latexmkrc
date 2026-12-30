# Run latexmk from the repository root.
@default_files = ('slides.tex');

$do_cd = 1;
$pdf_mode = 4;  # LuaLaTeX
$lualatex = 'lualatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error %O %S';
$bibtex_use = 2;

# Output PDF and SyncTeX to build/ at the repository root.
$out_dir = 'build';
