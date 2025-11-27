#!/bin/bash

# This script checks for broken links in all text-based files in the repository.
# It runs lychee on the entire repository and saves the output to a file.

echo "Checking for broken links..."

lychee --quiet --no-progress --exclude-path ./.git --exclude-path ./goldens --exclude-path ./node_modules --exclude broken_links.md --output broken_links.md --format markdown .

echo "Done. A report of broken links has been saved to broken_links.md"
