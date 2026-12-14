
#!/bin/bash

# Function to count files
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Count files in current directory
total=$(count_files)

echo "Welcome to Guessing Game!"
echo "Guess the number of files in this directory."

# Loop until the correct answer
while true
do
    read -p "Your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
    elif [ "$guess" -lt "$total" ]; then
        echo "Too low! Try again."
    elif [ "$guess" -gt "$total" ]; then
        echo "Too high! Try again."
    else
        echo "Congratulations! Correct answer!"
        break
    fi
done
