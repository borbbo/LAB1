#!/bin/bash

for (( dan=2; dan<=9; dan++ ))
do
    echo "---- [ $dan 단 ] ----"
    for (( i=1; i<=9; i++ ))
    do
        let "result = dan * i"
        echo "$dan x $i = $result"
    done
    echo ""
done
