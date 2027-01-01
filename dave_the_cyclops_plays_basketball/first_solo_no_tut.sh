#!/bin/sh
printf '\033c\033]0;%s\a' first_solo_no_tut
base_path="$(dirname "$(realpath "$0")")"
"$base_path/first_solo_no_tut.x86_64" "$@"
