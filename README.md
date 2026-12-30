# $S^3\times S^3$ 上の正則体積形式　講演スライド

[スライド (PDF)](slides.pdf) · [本文](slides.tex) · [体裁](s3xs3-talk.sty)

[s3xs3-lean](https://github.com/uedakazushi/s3xs3-lean) の内容を 60 分で話すためのスライド。表紙を含む本編 31 枚と補足 11 枚からなる。論文 v1.0 とコミット [`d68b5e1`](https://github.com/uedakazushi/s3xs3-lean/tree/d68b5e1) のソースに基づく。各頁の下端に、対応する論文の節と Lean のファイル名を示した。「別稿」は [reids-fantasy](https://github.com/uedakazushi/reids-fantasy) の `papers/volume-sphere.tex` を指す。

## 組版

```sh
latexmk slides.tex
```

LuaLaTeX を使う。書体はすべて TeX Live / MacTeX の full に入っている。

## 編集するところ

- 題目、氏名、所属、日付、場所は `slides.tex` の冒頭にある。所属は空欄、日付と場所は仮のもの。
- 配色、書体、ヘッダーとフッターは `s3xs3-talk.sty` にまとめた。
- 図はすべて TikZ で、本文中に直接書いた。
- 論文と記号を変えたところは、補足の最初の頁に対応表がある。
- 論文と別稿にない計算が三つある。$j(E_\tau)=-96^3$（9 頁）、$S_1\simeq S_2$（20 頁）、$D_5$ の根と尖点の対応（補足 A2、数値計算）。
