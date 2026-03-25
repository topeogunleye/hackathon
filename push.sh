#!/bin/bash

cd /path/to/your/repo

while true; do
    git add .
    
    # Get the names of all changed files
    changed_files=$(git diff --cached --name-only | tr '\n' ' ')
    
    if [ -z "$changed_files" ]; then
        echo "No changes to commit"
    else
        git commit -m "$changed_files"
        git push
        echo "Pushed: $changed_files"
    fi
    
    echo "Next push in 1 hour..."
    sleep 3600
done
