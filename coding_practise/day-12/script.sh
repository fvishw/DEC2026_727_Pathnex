#!/bin/bash

SOURCE="/var/log"
DEST="/backup/pathnex-$(date +%F).tar.gz"

tar -cfz $DEST $SOURCE

echo "backup created at $DEST"