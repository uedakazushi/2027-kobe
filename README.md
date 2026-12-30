# $S^3\times S^3$ 上の正則体積形式と Lean 4

植田一石（東京大学） · [Moduli spaces, singularities and related topics](https://sites.google.com/view/moduli-singularities-etc/) · 神戸大学  
2027年2月9日 10時〜11時（[暫定プログラム](https://www.dropbox.com/scl/fi/omq31phqaffep21p11ts1/program-ModuliSing-2027-tentative.pdf?dl=0&rlkey=rqyuvpq5y5ebo2cul0z3m9bon&st=cfzoh6gz)） · 2026-12-31 / v1.0

単連結で標準束が正則に自明なコンパクト複素三次元多様体で、$b_2=0$ と $b_3=2$ を同時に実現できるか。標準の滑らかな $S^3\times S^3$ の上でこの問いに答える構成を、十角形から始めて説明する。最後に Lean が検査した命題を読む。

## 組版と編集

最近の TeX Live で LuaLaTeX、LuaTeX-ja、原ノ味フォント、Latin Modern、beamer、PGF/TikZ、latexmk を使用する。外部画像、shell escape、Lean のインストールは不要。リポジトリ直下で実行する。

~~~sh
latexmk
latexmk kobe-notes.tex
~~~

| 用途 | 入力 | 出力 |
| --- | --- | --- |
| 日本語で投影 | [kobe.tex](kobe.tex) | `build/kobe.pdf` |
| 英語で投影 | [kobe-en.tex](kobe-en.tex) | `build/kobe-en.pdf` |
| 左に日本語スライド、右に発表者ノートと参照箇所 | [kobe-notes.tex](kobe-notes.tex) | `build/kobe-notes.pdf` |

最初のコマンドで両言語の投影版を作る。個別には `latexmk kobe.tex` または `latexmk kobe-en.tex`。投影版の文献やソース名にはリンクがある。ノート版ではリンクを無効にしている。

本文と図は [kobe.tex](kobe.tex)、質疑用は [supplement.tex](supplement.tex) に置いた。`\bi{日本語}{English}` で表示言語を切り替え、数式と図を共用する。`\talknote{話す内容}{参照箇所}` はノート版にだけ出る。VS Code ではこのフォルダーを開き、LaTeX Workshop で組版する。PDF と SyncTeX の出力先は `build/`。

## 60分の進行案

本編は33枚で約50分。33枚目を結びとし、残りの10分は質疑に充てる。

| スライド | 分 | 内容 |
| --- | ---: | --- |
| 1–4 | 5 | 最小の Betti 数と標準の滑らかな積 |
| 5–9 | 8 | 尖点幅、極大楕円 K3 曲面、24枚の被覆と十角形 |
| 10–14 | 8 | 二度の積分、判別式 $-19$、最大値原理と `ring` |
| 15–21 | 11 | トーラスの拡大、二種類の充填、平滑な値での貼り替え |
| 22–26 | 9 | 基本群、整数係数の $H_2$、Euler 数 |
| 27–29 | 5 | 原始類に沿う手術、六次元球面の判定と逆手術 |
| 30–33 | 4 | Lean の定理、独立な問題文との照合、結論 |

質疑では、周期の計算に34–35枚目、幅19の重なりに36–37枚目、整数係数の議論に38–39枚目、逆手術の座標に40枚目を使える。41枚目は文献とソースへのリンク。

## 数学と形式化の出典

[s3xs3-lean の参照版](https://github.com/uedakazushi/s3xs3-lean/tree/d68b5e1d66b375a30fd9d46f106192698ff08a3f) の [原稿](https://github.com/uedakazushi/s3xs3-lean/blob/d68b5e1d66b375a30fd9d46f106192698ff08a3f/papers/s3xs3-lean.tex) と [最終定理](https://github.com/uedakazushi/s3xs3-lean/blob/d68b5e1d66b375a30fd9d46f106192698ff08a3f/Bridge/Final.lean) に基づく。講演の対象は `S3xS3.exists_k_trivial` が述べる存在定理。検査範囲と公理については同版の [検証記録](https://github.com/uedakazushi/s3xs3-lean/blob/d68b5e1d66b375a30fd9d46f106192698ff08a3f/README.md) と [再現手順](https://github.com/uedakazushi/s3xs3-lean/blob/d68b5e1d66b375a30fd9d46f106192698ff08a3f/CLOUD.md) を参照。
