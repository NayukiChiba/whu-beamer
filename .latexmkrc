# XeLaTeX with all auxiliary files and the PDF under build/.
$pdf_mode = 5;
$out_dir = 'build';
$aux_dir = $out_dir;
# Each chapter included with \include writes a separate .aux file.
use File::Path qw(make_path);
make_path("$aux_dir/pages");
$xelatex = 'xelatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error %O %S';
@default_files = ('slide.tex');

# Some MacTeX universal Biber builds use a lipo option missing from recent CLT.
$biber = 'sh scripts/biber-macos.sh %O %S' if $^O eq 'darwin';
