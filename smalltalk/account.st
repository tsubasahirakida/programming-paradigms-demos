"題材A：銀行口座。クラスの定義も、クラスへのメッセージで書く"
Object << #Account
    slots: { #balance };
    package: 'Demo';
    install.
!

Account compile: 'initialize
    super initialize.
    balance := 1000'.

Account compile: 'balance
    ^ balance'.

Account compile: 'deposit: amount
    amount <= 0 ifTrue: [ ^ false ].
    balance := balance + amount.
    ^ true'.

Account compile: 'withdraw: amount
    (amount <= 0 or: [ amount > balance ]) ifTrue: [ ^ false ].
    balance := balance - amount.
    ^ true'.
!

| out account report |
out := ZnCharacterWriteStream on: Stdio stdout binary encoding: 'utf8'.
account := Account new.

report := [ :name :amount :ok |
    out
        nextPutAll: name , ' ' , amount printString , ': ';
        nextPutAll: (ok ifTrue: [ '成功' ] ifFalse: [ '失敗' ]);
        nextPutAll: ' 残高 ' , account balance printString;
        lf ].

report value: 'deposit' value: 500 value: (account deposit: 500).
report value: 'withdraw' value: 2000 value: (account withdraw: 2000).
report value: 'withdraw' value: 300 value: (account withdraw: 300).

"balance を書き換えるメッセージは、定義していない"
[ account balance: -500 ]
    on: MessageNotUnderstood
    do: [ :e | out nextPutAll: e messageText; lf ].
out nextPutAll: '残高 ' , account balance printString; lf.

Smalltalk snapshot: false andQuit: true.
