# Running latexmk at the project root builds both projection versions.
@default_files = ('kobe.tex', 'kobe-en.tex');
$pdf_mode = 4;
$lualatex = 'lualatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error %O %S';
$out_dir = 'build';
