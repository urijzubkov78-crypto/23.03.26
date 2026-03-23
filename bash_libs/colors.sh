#!/bin/bash
# ~/bash_libs/colors.sh

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

print_red() {
    echo -e "${RED}$1${NC}"
}

print_green() {
    echo -e "${GREEN}$1${NC}"
}

print_yellow() {
    echo -e "${YELLOW}$1${NC}"
}

print_blue() {
    echo -e "${BLUE}$1${NC}"
}

print_header() {
    local title="$1"
    local border=""
    local i

    for ((i = 0; i < ${#title}; i++)); do
        border+="="
    done

    echo -e "${BLUE}${border}${NC}"
    echo -e "${BLUE}${title}${NC}"
    echo -e "${BLUE}${border}${NC}"
}
