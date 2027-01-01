# Both editions share the mathematics, illustrations and speaker notes.
@default_files = ('2027-kobe.tex', '2027-kobe-en.tex');
$do_cd = 1;
$pdf_mode = 4;
$lualatex = 'lualatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error %O %S';
$out_dir = 'build';
