# 標準の $S^3\times S^3$ 上の正則体積形式とその Lean 形式化（講演スライド）

[s3xs3-lean](https://github.com/uedakazushi/s3xs3-lean)（v1.0）の研究集会講演用 Beamer スライド。

## 組版

LuaLaTeX、LuaTeX-ja（原ノ味フォント）、Beamer、TikZ、latexmk を使用する。リポジトリ直下で以下を実行すると `build/slides.pdf` と `build/slides.synctex.gz` が生成される。

```sh
latexmk
```

VS Code ではリポジトリ直下を開き、LaTeX Workshop 拡張機能から `.latexmkrc` の設定を用いて保存時ビルドと SyncTeX の双方向ジャンプを利用できる。生成された PDF と中間ファイルは `build/` に出力し、Git では追跡しない。
