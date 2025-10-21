#!/bin/bash

echo -n "몇 번째 피보나치 수열까지 출력할까요? (숫자 입력): "

read n
a=0
b=1

echo "--- $n 개의 피보나치 수열을 출력합니다 ---"

for (( i=0; i<n; i++ ))
do
    echo -n "$a "
    let "next = a + b"
    a=$b
    b=$next
done
echo ""
