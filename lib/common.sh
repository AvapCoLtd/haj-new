# haj-new 共通。各コマンドが規約フックの後に読む (フックを速く保つため)。

die() {
  echo "error: $*" >&2
  exit 1
}

# 名前の検証。制約は haj コアの SPEC §2.6 と同じ + 生成器としての文字種制限。
# 予約語リストはコアの is_reserved と同期させること。
valid_name() {
  case "$1" in
    "" | .* | -*) return 1 ;;
  esac
  case "$1" in
    *[!A-Za-z0-9._-]*) return 1 ;;
  esac
  for R in help commands which config completion docs env exec sh run \
    selfupgrade secrets tree __complete; do
    [ "$1" = "$R" ] && return 1
  done
  return 0
}

# 雛形を描画して 0755 で置く: render <名前> <呼び出し> <ヘルプの引き方> <出力先>
# 既にあれば何もしない (上書きは事故)。
render() {
  [ -e "$4" ] && die "既にあります: $4"
  mkdir -p "$(dirname "$4")"
  sed -e "s/__NAME__/$1/g" -e "s|__INVOCATION__|$2|g" -e "s|__HELP_HINT__|$3|g" \
    "${HAJ_ROOT:?}/templates/executable.sh" > "$4"
  chmod 755 "$4"
}
