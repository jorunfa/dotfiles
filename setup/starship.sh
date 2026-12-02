#!/bin/bash

# SCRIPT_DIR == Same folder as the script is placed in
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
source "${SCRIPT_DIR}/utils.sh"

create_symlinks() {
    print_info "Creating symlinks to the starship config"
    ${SCRIPT_DIR}/symlink_dotfiles.sh "../dotfiles/starship/" ~/.config/ false
    printf "\n"
}


print_heading "starship"
print_in_gray "The shell prompt. It's installed as an essential brew package, so this only sets up the config\n\n"

create_symlinks
