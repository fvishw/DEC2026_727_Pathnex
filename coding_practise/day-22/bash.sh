#!/bin/bash


USAGE = $(df -h / | tail -1 | awk '{print $5}')