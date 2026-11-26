#!/usr/bin/env bash
# This script calculates simple interest from principal, annual rate, and time in years.
# Formula: simple interest = principal * time * rate / 100

set -euo pipefail

read -r -p "Enter the principal: " principal
read -r -p "Enter time period in years: " time
read -r -p "Enter rate of interest per year: " rate

interest=$(awk -v p="$principal" -v t="$time" -v r="$rate" 'BEGIN { printf "%.2f", p * t * r / 100 }')
printf 'The simple interest is: %s\n' "$interest"

