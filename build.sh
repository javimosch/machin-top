#!/bin/sh
machin encode top.src > top.mfl
machin build top.mfl -o top
echo "built top ($(ls -lh $dir | awk '{print $5}'))"
