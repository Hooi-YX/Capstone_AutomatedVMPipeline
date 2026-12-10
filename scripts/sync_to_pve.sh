#!/bin/bash
# usage: ./myscript [-v] [-n NAME] [-h]

set -eu

# ---- defaults ----
verbose=0
name="world"

usage() {
    cat <<EOF
usage: $(basename "$0") [-v] [-n NAME] [-h]

  -v        verbose output
  -n NAME   say hello to NAME (default: world)
  -h        show this help

No options are required; running with no arguments prints "hello, world".
EOF
}

# ---- default behavior when no args ----
if [ $# -eq 0 ]; then
    echo "hello, world"
    exit 0
fi

# ---- parse options ----
while getopts ":vn:h" opt; do
    case "$opt" in
        v) verbose=1 ;;
        n) name=$OPTARG ;;
        h) usage; exit 0 ;;
        :) echo "error: -$OPTARG requires an argument" >&2; exit 2 ;;
        \?) echo "error: unknown option -$OPTARG" >&2; usage >&2; exit 2 ;;
    esac
done
shift $((OPTIND - 1))

# ---- main ----
[ "$verbose" -eq 1 ] && echo "verbose mode: name=$name" >&2
echo "hello, $name"
