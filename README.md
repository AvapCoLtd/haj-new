# haj-new — コマンド/タスク/ツリーの雛形を作る haj ツリー

{@project haj}
{@link rel=profile} [haj profile](https://gitlab.avaper.day/avap/haj/gitlab-profile)

規約フック一式入りの雛形を、正しい置き場に 0755 で生成する。実行ビットの
付け忘れ・予約語の名前・フックの順序といった既知の落とし穴を、生成時に潰す。

`expose = namespace` のツリーなので、素の語彙には生えず `haj new <名前>` で呼ぶ
(**haj 0.25.0 以上**)。

## 入れ方

```sh
haj tree install https://github.com/AvapCoLtd/haj-new.git
```

## 使い方

```sh
haj new                        # 一覧
haj new task build             # .haj/tasks/build (haj run build で呼ぶ)
haj new command mig            # .haj/commands/mig (haj mig で呼ぶ)
haj new command --user mig     # ~/.config/haj/commands/mig (個人スコープ)
haj new tree ./my-tools        # 配布ツリーの骨組み (--namespace で expose 宣言)
haj new project                # .haj/ を作る (プロジェクト境界を切る)
```

- 既存ファイルは上書きしない
- 雛形の実体は `templates/executable.sh`。組織仕様にしたければこのリポジトリを
  fork して `haj tree install --name new <fork の URL>` で差し替えればよい
- 書き方の解説は `haj docs writing-commands`
