#!/bin/bash

# Script Name: PathFormat.sh

# Description: This script validates if the given PATH variable is well-formed.

# Usage:
#   chmod +x validate_path.sh
#   ./PathFormat.sh "path_value"
# Example:
#   ./PathFormat.sh "/usr/bin:/usr/local/bin:/sbin"

# Check if at least one parameter is passed
if [ "$#" -lt 1 ]; then
    echo "$0: The script need at least one parameter to work so put one ." >&2
    exit 1
fi

# Assign the input to a variable
input_path="$1"

# Define the regular expression for a valid PATH
path_regex='^(/([A-Za-z_-]+))(:(/([A-Za-z_-]+)))*$'

# Check if the input matches the regular expression
if [[ "$input_path" =~ $path_regex ]]; then
    echo "The PATH is valid :" "$input_path"
else
    echo "Error: Invalid PATH format : " "$input_path" >&2
    exit 2
fi
