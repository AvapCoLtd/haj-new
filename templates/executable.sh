#!/bin/sh
set -eu

case "${1:-}" in
  --haj-describe) echo "TODO: 一行の説明"; exit 0 ;;
  --haj-help)     cat <<'EOF'
使い方: __INVOCATION__ <引数...>

TODO: 詳しい使い方。__HELP_HINT__ で表示される。
EOF
    exit 0 ;;
  --haj-complete)
    shift
    # $# = 入力済みの語数。0 なら1語目の候補を返す ($# -le 1 と書くと1つずれる)
    # 自由入力の位置では丸括弧の1行を返すと、補完はそれを説明として出す。
    # if [ $# -eq 0 ]; then printf '%s\n' up down; fi
    exit 0 ;;
  # 設定値 (接続先・エンジン名・パス等) を持つコマンドでは必須:
  # ハードコードせず MY_VAR="${MY_VAR:-既定値}" で env に昇格し、実効値をここで申告する
  # --haj-env)
  #   # KEY=value で出す (--env-file にそのまま渡せる形式。# はコメント)
  #   printf '%s\n' "# 説明" "MY_VAR=${MY_VAR:-既定値}"
  #   exit 0 ;;
esac

# ---- ここから本体。重い初期化はフックの後に置く (TAB の速さに直結する) ----
# 設定値はハードコードせず、冒頭で MY_VAR="${MY_VAR:-既定値}" と受けて上書き可能に
# 共通ライブラリが要るなら: . "${HAJ_ROOT:?}/lib/common.sh"
# 破壊的な処理なら対象を名乗る: echo "==> ${HAJ_PROJECT:-?}: ..."

echo "TODO: __NAME__ の本体"
