#!/bin/bash

LOAD = $(uptime | awk '{print $10}')

echo "current cpu load is $LOAD"