#!/bin/bash

# Normalized paths
VM="/usr/local/squeak/squeak.sh"
IMAGE="/usr/local/squeak/squeak.image"
RUNNER="runner.st"

if [ ! -f "$VM" ]; then
    echo "Error: Squeak VM wrapper not found at $VM"
    exit 1
fi

if [ ! -f "$IMAGE" ]; then
    echo "Error: Squeak Image not found at $IMAGE"
    exit 1
fi

echo "Running Squeak Tests..."
# -vm-sound-null: Prevents audio hangs
# -vm-display-null: Prevents X11 errors
"$VM" -noevents -vm-display-null -vm-sound-null "$IMAGE" -c "$(pwd)" -d "Smalltalk openSourceFiles. MultiByteFileStream guessDefaultLineEndConvention" -f "$RUNNER" &

# Capture the Process ID (PID) of the last background command
PID=$!
echo "Background process started with PID: $PID"
ps "$PID"

ELAPSED_TIME=0

# Loop while the process is running and the timeout hasn't been reached
while kill -0 $PID 2> /dev/null; do
    if [ $ELAPSED_TIME -ge 39 ]; then
        echo "Timeout reached. Killing process $PID."
        kill $PID # Send SIGTERM to allow graceful exit
        sleep 1 # Give it a moment to terminate
        if kill -0 $PID 2> /dev/null; then
            echo "Process did not terminate gracefully. Sending SIGKILL."
            kill -9 $PID # Force kill if necessary
        fi
        break
    fi

    sleep 1 # Check every second
    ((ELAPSED_TIME++))
done

if grep -q "RESULT: SUCCESS" runner.log; then
    echo "Tests Passed!"
    exit 0
else
    echo "Tests Failed!"
    exit 1
fi
