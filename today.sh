#!/bin/bash

# select what editor to use
editor="nvim +3"  # neovim
# editor="open"     # default
# editor="vim +3"   # vim
# editor="code"     # vscode
# editor="nano"     # nano
# editor="nano"     # nano
# editor="obsidian" # obsidian

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
entry_dir="$root_dir/$(date "+%Y")/$(date +"%m-%b" | tr '[:upper:]' '[:lower:]')"
file_name="$(date "+%d-%a" | tr '[:upper:]' '[:lower:]').md"
file="$entry_dir/$file_name"

# create directory if doesn't exist already 
mkdir -p "$entry_dir"

if [ ! -f "$file" ]; then
    header="$(date +"%B%e, %Y (%A %H:%M)" | tr '[:upper:]' '[:lower:]')"
    printf "# %s\n\n\n" "$header" > "$file"
    echo "Created new journal entry at: $file"
fi

echo "Today's journal entry at: $file"

$editor $file
