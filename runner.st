"runner.st -- Robust Headless Runner"
| logFile |
    logFile := FileStream forceNewFileNamed: 'runner.log'.
[
    | suite result before added |

    [
        logFile nextPutAll: 'Loading MyApp.cs...'; cr; flush.
        Smalltalk environment beCurrentDuring: [(FileStream fileNamed: 'src/MyApp.cs') fileIn].

        logFile nextPutAll: 'Loading MyTests.cs...'; cr; flush.
        before := TestCase allSubclasses.
        Smalltalk environment beCurrentDuring: [(FileStream fileNamed: 'tests/MyTests.cs') fileIn].
    ] on: ProgressInitiationException do: [ :note |
        note sendNotificationsTo: [ :min :max :curr | "ignore" ]
    ].

    added := TestCase allSubclasses removeAll: before; yourself.
    added isEmpty
        ifTrue: [
            logFile nextPutAll: 'WARNING: No tests found.'; close.
            Smalltalk quitPrimitive ]
        ifFalse: [
            suite := TestSuite new.
            added do: [:each | each addToSuite: suite fromMethods: each testSelectors ] ].

    logFile nextPutAll: 'Running tests...'; cr; flush.

    result := suite run.

    logFile nextPutAll: '--------------------------------'; cr.
    result hasPassed ifTrue: [
        logFile nextPutAll: 'RESULT: SUCCESS'.
    ] ifFalse: [
        logFile nextPutAll: 'RESULT: FAILURE'.
        logFile cr; nextPutAll: 'Failures: ', result failureCount asString.
        logFile cr; nextPutAll: 'Errors: ', result errorCount asString.
    ].
    logFile close.

] on: Error, Warning, Halt do: [:ex |
    logFile nextPutAll: 'CRITICAL ERROR: ', ex description; cr.
    ex class == SyntaxErrorNotification ifTrue: [
		    logFile nextPutAll: 'Syntax error: '; cr; nextPutAll: ex errorCode
		] ifFalse: [
        logFile nextPutAll: ex description; cr; nextPutAll: ex signalerContext longStack.
    ].
    logFile close.
].
Smalltalk quitPrimitive
