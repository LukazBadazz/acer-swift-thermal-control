#!/bin/bash
# /usr/local/bin/thermal-control.sh
# Bare-bones ACPI thermal mode switcher for Acer Swift X 14 (SFX14-71G)
# Requires 'acpi_call' kernel module.

ACPI_METHOD="\_SB.PC00.WMID.WMAA"
STATE_FILE="/run/acer_thermal_mode"

# Auto-elevate to root silently if called via standard user for 'set' commands
if [[ $1 == "set" && "$EUID" -ne 0 ]]; then
    exec sudo "$0" "$@"
fi

# Initialize state on first run (Runs as root if 'set' was called)
if [ ! -f "$STATE_FILE" ]; then
    echo "normal" > "$STATE_FILE"
    chmod 666 "$STATE_FILE"
fi

set_mode() {
    local MODE=$1
    case "$MODE" in
        "quiet")       echo "$ACPI_METHOD 1 1 {7, 0, 2, 0}" > /proc/acpi/call ;;
        "normal")      echo "$ACPI_METHOD 1 1 {7, 0, 0, 0}" > /proc/acpi/call ;;
        "performance") echo "$ACPI_METHOD 1 1 {7, 0, 3, 0}" > /proc/acpi/call ;;
        "turbo")       echo "$ACPI_METHOD 1 1 {7, 0, 4, 0}" > /proc/acpi/call ;;
        "get-json")
            CURRENT=$(cat "$STATE_FILE" 2>/dev/null || echo "normal")
            case "$CURRENT" in
                "quiet")       ICON="󰌪"; NAME="Quiet";;
                "normal")      ICON="󰾅"; NAME="Normal";;
                "performance") ICON="󱐋"; NAME="Performance";;
                "turbo")       ICON="󱓞"; NAME="Turbo";;
                *)             ICON="?"; NAME="Unknown";;
            esac
            printf '{"text": "%s", "tooltip": "Thermal Mode: %s", "class": "%s"}\n' "$ICON" "$NAME" "$CURRENT"
            return
            ;;
        *) echo "Usage: $0 {set quiet|normal|performance|turbo | get-json}"; exit 1 ;;
    esac
    
    echo "$MODE" > "$STATE_FILE"
    pkill -RTMIN+11 waybar 2>/dev/null
}

if [[ $1 == "set" ]]; then
    set_mode "$2"
elif [[ $1 == "get-json" ]]; then
    set_mode "get-json"
else
    echo "Usage: $0 {set quiet|normal|performance|turbo | get-json}"
fi
