haj {TREE} command [--user] <名前>                          commands/<名前> の雛形 (規約フック一式・0755)
haj {TREE} task <名前>                                      .haj/tasks/<名前> の雛形 (haj run <名前> で呼ぶ)
haj {TREE} tree <dir> [--namespace] [--remote-origin <URL>]  配布ツリーの骨組み (config + commands + quickref、git init まで)
haj {TREE} project [<名前>]                                 ここに .haj/ を作る (プロジェクト境界を切る)
