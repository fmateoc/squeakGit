"MyTests.cs: Tests for Calculator class"
TestCase subclass: #CalculatorTest
	instanceVariableNames: 'calculator'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'MyTests'!

!CalculatorTest methodsFor: 'running'!
setUp
	calculator := Calculator new! !

!CalculatorTest methodsFor: 'testing'!
testAdd
	self assert: (calculator add: 3 to: 4) = 7! !

!CalculatorTest methodsFor: 'testing'!
testSubtract
	self assert: (calculator subtract: 3 from: 10) = 7! !
