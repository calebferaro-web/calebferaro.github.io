#!/bin/bash

score=$1
total=$2

percentage=$((score * 100 / total))

echo
echo "========================"
echo "   AUTOMATIC GRADING"
echo "========================"

echo "Score: $score out of $total"
echo "Percentage: $percentage%"

if [ $percentage -ge 80 ]; then
    echo "Grade: A"
elif [ $percentage -ge 70 ]; then
    echo "Grade: B"
elif [ $percentage -ge 60 ]; then
    echo "Grade: C"
elif [ $percentage -ge 50 ]; then
    echo "Grade: D"
else
    echo "Grade: F"
fi

if [ $percentage -ge 50 ]; then
    echo "Result: PASS"
else
    echo "Result: FAIL"
fi
