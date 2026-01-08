'From Squeak5.3 of 21 April 2020 [latest update: #19431] on 18 October 2020 at 10:48:33 am'!
TestCase subclass: #CalculatorTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'MyApp-Tests'!

!CalculatorTest methodsFor: 'tests'!
testAdd
	self assert: ((Calculator new add: 1 to: 2) = 3)! !

!CalculatorTest methodsFor: 'tests'!
testSubtract
	self assert: ((Calculator new subtract: 2 from: 5) = 3)! !
