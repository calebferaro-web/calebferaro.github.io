
#!/bin/bash

clear

echo "=============================="
echo "     TERMINAL COMMANDS QUIZ"
echo "=============================="

score=0

echo
echo "Question 1:"
echo "Which command displays files and folders?"
echo "A. cd"
echo "B. ls"
echo "C. pwd"
read -p "Your answer: " answer

if [ "$answer" = "B" ] || [ "$answer" = "b" ]; then
    echo "Correct!"
    score=$((score + 1))
else
    echo "Incorrect! Answer: B"
fi

echo
echo "Question 2:"
echo "Which command changes the current directory?"
echo "A. cd"
echo "B. ls"
echo "C. rm"
read -p "Your answer: " answer

if [ "$answer" = "A" ] || [ "$answer" = "a" ]; then
    echo "Correct!"
    score=$((score + 1))
else
    echo "Incorrect! Answer: A"
fi

echo
echo "Question 3:"
echo "Which command creates a folder?"
echo "A. rm"
echo "B. mkdir"
echo "C. cat"
read -p "Your answer: " answer

if [ "$answer" = "B" ] || [ "$answer" = "b" ]; then
    echo "Correct!"
    score=$((score + 1))
else
    echo "Incorrect! Answer: B"
fi

echo
echo "Question 4:"
echo "Which command shows your current directory?"
echo "A. cp"
echo "B. mv"
echo "C. pwd"
read -p "Your answer: " answer

if [ "$answer" = "C" ] || [ "$answer" = "c" ]; then
    echo "Correct!"
    score=$((score + 1))
else
    echo "Incorrect! Answer: C"
fi

echo
echo "Question 5:"
echo "Which command clears the terminal screen?"
echo "A. clear"
echo "B. ls"
echo "C. cd"
read -p "Your answer: " answer

if [ "$answer" = "A" ] || [ "$answer" = "a" ]; then
    echo "Correct!"
    score=$((score + 1))
else
    echo "Incorrect! Answer: A"
fi

echo
echo "Question 6:"
echo "Which command creates an empty file?"
echo "A. cat"
echo "B. touch"
echo "C. pwd"
read -p "Your answer: " answer

if [ "$answer" = "B" ] || [ "$answer" = "b" ]; then
    echo "Correct!"
    score=$((score + 1))
else
    echo "Incorrect! Answer: B"
fi

echo
echo "Question 7:"
echo "Which command copies a file?"
echo "A. mv"
echo "B. rm"
echo "C. cp"
read -p "Your answer: " answer

if [ "$answer" = "C" ] || [ "$answer" = "c" ]; then
    echo "Correct!"
    score=$((score + 1))
else
    echo "Incorrect! Answer: C"
fi

echo
echo "Question 8:"
echo "Which command moves or renames a file?"
echo "A. mv"
echo "B. ls"
echo "C. cat"
read -p "Your answer: " answer

if [ "$answer" = "A" ] || [ "$answer" = "a" ]; then
    echo "Correct!"
    score=$((score + 1))
else
    echo "Incorrect! Answer: A"
fi

echo
echo "Question 9:"
echo "Which command removes a file?"
echo "A. mkdir"
echo "B. rm"
echo "C. pwd"
read -p "Your answer: " answer

if [ "$answer" = "B" ] || [ "$answer" = "b" ]; then
    echo "Correct!"
    score=$((score + 1))
else
    echo "Incorrect! Answer: B"
fi

echo
echo "Question 10:"
echo "Which command displays file contents?"
echo "A. cp"
echo "B. cd"
echo "C. cat"
read -p "Your answer: " answer

if [ "$answer" = "C" ] || [ "$answer" = "c" ]; then
    echo "Correct!"
    score=$((score + 1))
else
    echo "Incorrect! Answer: C"
fi

echo
echo "=============================="
echo "QUIZ COMPLETED"
echo "Your score: $score out of 10"
echo "=============================="

bash grading.sh "$score" 10
