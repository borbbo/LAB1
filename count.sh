#!/bin/bash

echo "현재 디렉토리의 파일 개수를 셉니다..."

count=$(ls -l | grep "^-" | wc -l)

echo "이 디렉토리의 파일 개수는 $count 개 입니다."
