#!/bin/bash

git add .
echo Type commit message: 
read commit_message
git commit -m "$commit_message"
git push
