#!/bin/bash
awww img "$1" \
  --transition-type grow \
  --transition-pos 0.5,0.5 \
  --transition-duration 1 \
  --transition-fps 60
