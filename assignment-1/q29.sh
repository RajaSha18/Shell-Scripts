#!/bin/bash
# Answer for question 29: the output illustrates PID expansion and variable names.
a=b
b=c=d=c
echo "$$b"
echo "$$$d"
