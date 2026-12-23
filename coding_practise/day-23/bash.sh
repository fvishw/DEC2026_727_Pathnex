#!/bin/bash
PID =$(ps aux --sort=-%CPU | grep 'NR==2{print $2}')

pkill "killing process id: $PID"

kill -9 $PID