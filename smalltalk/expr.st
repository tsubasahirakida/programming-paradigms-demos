"題材B：式の評価。共通の親クラスもインターフェースも宣言しない"
Object << #Num slots: { #value }; package: 'Demo'; install.
Object << #Add slots: { #left . #right }; package: 'Demo'; install.
Object << #Mul slots: { #left . #right }; package: 'Demo'; install.
!

Num compile: 'setValue: aNumber
    value := aNumber'.
Num class compile: 'value: aNumber
    ^ self new setValue: aNumber; yourself'.
Num compile: 'eval
    ^ value'.
Num compile: 'show
    ^ value printString'.

Add compile: 'setLeft: a right: b
    left := a.
    right := b'.
Add class compile: 'left: a right: b
    ^ self new setLeft: a right: b; yourself'.
Add compile: 'eval
    ^ left eval + right eval'.
Add compile: 'show
    ^ ''('' , left show , '' + '' , right show , '')'''.

Mul compile: 'setLeft: a right: b
    left := a.
    right := b'.
Mul class compile: 'left: a right: b
    ^ self new setLeft: a right: b; yourself'.
Mul compile: 'eval
    ^ left eval * right eval'.
Mul compile: 'show
    ^ ''('' , left show , '' * '' , right show , '')'''.
!

| out tree |
out := ZnCharacterWriteStream on: Stdio stdout binary encoding: 'utf8'.
tree := Add
    left: (Num value: 1)
    right: (Mul left: (Num value: 2) right: (Num value: 3)).
out nextPutAll: tree eval printString; lf.
out nextPutAll: tree show; lf.

Smalltalk snapshot: false andQuit: true.
