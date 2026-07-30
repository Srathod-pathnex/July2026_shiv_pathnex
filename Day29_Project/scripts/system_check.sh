#!/bin/bash

echo "CPU"
lscpu | grep "Model name"
echo "......."

echo "Memory"
free -h
echo "......."


echo "Disk"
du -h
echo "......."


echo "IP"
hostname-I
echo "......."


echo "Top process"
ps aux --sort=-$cpu | head
echo "......."