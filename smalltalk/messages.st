"全部がオブジェクトで、やり取りはメッセージ"
| out |
out := ZnCharacterWriteStream on: Stdio stdout binary encoding: 'utf8'.

"足し算も掛け算もメッセージ。左から順に送る"
out nextPutAll: (3 + 4 * 2) printString; lf.
out nextPutAll: (3 + (4 * 2)) printString; lf.

"数も true もクラスも、オブジェクト"
out nextPutAll: 3 class printString; lf.
out nextPutAll: true class printString; lf.
out nextPutAll: 3 class class printString; lf.

"条件分岐は、真偽値へのメッセージ"
out nextPutAll: ((3 > 2) ifTrue: [ 'yes' ] ifFalse: [ 'no' ]); lf.

"繰り返しは、数へのメッセージ"
1 to: 3 do: [ :i | out nextPutAll: i printString; lf ].

"応えられないメッセージは、実行時にエラーになる"
[ 3 foo ] on: MessageNotUnderstood do: [ :e | out nextPutAll: e messageText; lf ].

Smalltalk snapshot: false andQuit: true.
