#!/bin/bash

file=$1

awk -f task6.awk "$file" > temp.txt

head -n 1 temp.txt

tail -n +2 temp.txt | sort

rm temp.txt