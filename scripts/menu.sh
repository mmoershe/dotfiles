#!/bin/bash

# Usage: menu <prompt> "<icon> <label>"...
# Prints the label of the chosen entry, or nothing if the menu was closed.
menu() {
    local prompt="$1"
    shift

    # The icons are wide, so widen the space after them. sed removes the icon from the choice.
    printf "%s\n" "${@/ /   }" |
        walker --dmenu --placeholder "$prompt" --hideqa --minwidth 300 --minheight 1 |
        sed 's/^[^ ]* *//'
}

# Usage: run_in_terminal <script>
run_in_terminal() {
    kitty --detach bash -c "bash '$1'; read -rp 'Press Enter to close'"
}
