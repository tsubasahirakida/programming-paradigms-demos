"これは実行時エラーになるのが正しい"
| out |
out := ZnCharacterWriteStream on: Stdio stdout binary encoding: 'utf8'.
out nextPutAll: '1行目は実行される'; lf.
3 foo.
out nextPutAll: 'この行は実行されない'; lf.
Smalltalk snapshot: false andQuit: true.
