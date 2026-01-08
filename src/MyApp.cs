"MyApp.cs: Simple Calculator class"
"Fix for missing SourceFiles in headless environment"
| sf |
sf := Smalltalk at: #SourceFiles ifAbsent: [nil].
sf ifNil: [
    (Smalltalk hasClassNamed: #SourceFileArray)
        ifTrue: [ sf := (Smalltalk at: #SourceFileArray) new ]
        ifFalse: [ sf := Array new: 2 ].
    Smalltalk at: #SourceFiles put: sf.
].
(sf at: 2) ifNil: [
    sf at: 2 put: (FileStream forceNewFileNamed: 'temp.changes').
]!

Object subclass: #Calculator
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'MyApp'!

!Calculator methodsFor: 'operations'!
add: aNumber to: anotherNumber
	^aNumber + anotherNumber! !

!Calculator methodsFor: 'operations'!
subtract: aNumber from: anotherNumber
	^anotherNumber - aNumber! !
