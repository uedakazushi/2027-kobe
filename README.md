# $S^3\times S^3$ 上の正則体積形式

植田一石（東京大学） · [Moduli spaces, singularities and related topics](https://sites.google.com/view/moduli-singularities-etc/) · 神戸大学  
講演予定 2027年2月9日 · 資料 2027-01-01 / v1.0

楕円 K3 曲面の超越格子が、トーラス族の周期の構成と整数第二ホモロジーの消滅の両方に現れる。Euler 完全列から出発して、19 角形を二枚の Hopf 曲面に替える局所模型と、滑らかなファイバーでの貼り替えを説明する。

## 投影版と講演メモ

日本語版は [2027-kobe.tex](2027-kobe.tex)、英語版は [2027-kobe-en.tex](2027-kobe-en.tex)。同じ本文・数式・TikZ 図から 16:9 の投影版を生成する。各版とも本編 31 枚と予備 5 枚。日本語の講演メモは各フレームの `\note` にあり、通常の投影版では非表示。

LuaLaTeX、latexmk、Beamer、TikZ、LuaTeX-ja、Harano Aji フォントを含む TeX Live 環境で、リポジトリ直下から次を実行する。

```sh
latexmk
```

出力は `build/2027-kobe.pdf` と `build/2027-kobe-en.pdf`。片方だけなら `latexmk 2027-kobe.tex` または `latexmk 2027-kobe-en.tex`。LaTeX Workshop ではリポジトリのルートを開いて対応する主ファイルをビルドする。分割ファイルからは日本語版をビルドする。

スライドと講演メモを交互に配した 72 ページの PDF は、投影版の組版後に次のコマンドで作れる。初回はしおりを確定するため同じコマンドをもう一度実行する。

```sh
lualatex -synctex=1 -halt-on-error -interaction=nonstopmode -file-line-error -output-directory=build -jobname=kobe-notes '\def\KobeNotes{}\input{2027-kobe.tex}'
lualatex -synctex=1 -halt-on-error -interaction=nonstopmode -file-line-error -output-directory=build -jobname=kobe-en-notes '\def\KobeNotes{}\input{2027-kobe-en.tex}'
```

## 60 分枠の進行案

| 枚 | 時間 | 話題 | 本文 |
|---|---:|---|---|
| 1–4 | 5 分 | 最小の Betti 数、Calabi–Eckmann、Engel の四周期 | [opening.tex](opening.tex) |
| 5–12 | 14 分 | 超越格子、Euler 完全列、トーサー、体積形式 | [periods.tex](periods.tex) |
| 13–21 | 17 分 | 八枚の横断円板、階段の図、二成分の差、貼り替え | [fillings.tex](fillings.tex) |
| 22–28 | 14 分 | 基本群と整数第二ホモロジー | [topology.tex](topology.tex) |
| 29–31 | 5 分 | 微分同相型、代数的簡約、まとめ | [topology.tex](topology.tex) |
| 32–36 | 質疑 5 分 | Leray の積、乗数、固有性、積トーラス、Lean との比較 | [supplement.tex](supplement.tex) |

図は [figures.tex](figures.tex) と各節の TikZ に含めた。31 枚目で本編が終わる。時間が短ければ、17–18 枚目は階段の図で二つの角を指し、26–27 枚目は交叉数 1 の意味に絞る。

## 数学的な位置づけ

- [幾何学的構成の原稿](https://github.com/uedakazushi/s3xs3/blob/f8af01d574d8e51d2b900b9a75efc51acc322756/papers/s3xs3.tex) の定理 1.1 の存在部分を扱う。講演では超越格子の基底を使う場合に絞り、交叉形式の値 1 と Smale の分類で位相の議論を短くした。
- [s3xs3-lean](https://github.com/uedakazushi/s3xs3-lean/tree/d68b5e1d66b375a30fd9d46f106192698ff08a3f) の定理 `S3xS3.exists_k_trivial` は、標準の滑らかな積上の正則体積形式をもつ複素構造の存在を与える。講演で使う短い証明、代数次元の計算、両経路の具体例の双正則同型性はいずれもこの形式命題の範囲外。形式証明の方針は [解説原稿](https://github.com/uedakazushi/s3xs3-lean/blob/d68b5e1d66b375a30fd9d46f106192698ff08a3f/papers/s3xs3-lean.tex) を参照。
- 構成の動機づけには [Philip Engel, *Complex structures on $S^6$*](https://arxiv.org/abs/2609.38442) を参考にした。局所模型の先行例は [Hexagon 2612.00159v2](https://hexagonmath.org/pdf/2612.00159v2)（AI 生成原稿）§§31–32。各スライドに該当する文献をリンクした。

この資料は ChatGPT を用いて作成した講演用草稿。数学の原稿と Lean コードの正本はそれぞれ上記の研究リポジトリにある。
