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

'From Squeak5.3 of 21 April 2020 [latest update: #19431] on 18 October 2020 at 10:48:33 am'!
Object subclass: #Calculator
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'MyApp'!

!Calculator methodsFor: 'arithmetic'!
add: aNumber to: anotherNumber
	^ aNumber + anotherNumber! !

!Calculator methodsFor: 'arithmetic'!
subtract: aNumber from: anotherNumber
	^ anotherNumber - aNumber! !
