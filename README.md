# Acer Swift X Thermal Control (SFX14-71G)

A minimalist script to enable hardware thermal mode switching (Quiet, Normal, Performance, Turbo) on the Acer Swift X 14 (SFX14-71G) under Linux.

---

## ⚠️ WARNING: Use at Your Own Risk
Triggering raw ACPI methods bypasses standard OS safety boundaries. While these commands have been verified on the hardware below, incorrect usage or different firmware versions **could theoretically damage your hardware**. The author is not responsible for any issues.

---

## Hardware Focus
This implementation was specifically reverse-engineered and verified on:
- **Model**: Acer Swift X 14 (SFX14-71G)
- **BIOS Version**: V1.51 (Date: 08/01/2023)
- **Interface**: `\_SB.PC00.WMID.WMAA` (ACPI WMI)

## How it Works
The script uses the `acpi_call` kernel module to send a 4-byte buffer to the laptop's Embedded Controller (EC). This triggers the same hardware profiles normally controlled by the "AcerSense" or "Acer Care Center" software in Windows.

| Mode | ACPI Command |
| :--- | :--- |
| **Quiet** | `{7, 0, 2, 0}` |
| **Normal** | `{7, 0, 0, 0}` |
| **Performance** | `{7, 0, 3, 0}` |
| **Turbo** | `{7, 0, 4, 0}` |

## Prerequisites
1. **acpi_call**: You must have the `acpi_call` kernel module installed and loaded (`modprobe acpi_call`).

## Setup & Usage

### 1. Script Installation
1. Move `thermal-control.sh` to `/usr/local/bin/`.
2. Make it executable: `chmod +x /usr/local/bin/thermal-control.sh`.
3. Add a `sudoers` rule to allow passwordless switching (optional but recommended for Waybar integration).

### 2. Waybar Integration
See the `waybar-integration/` folder for copy-pasteable snippets.

- **Click Action**: Opens your power selection menu.
- **Icon**: Updates automatically to reflect the hardware's active thermal profile.

## EDIT:
Check out https://github.com/Bristance/acer-swift-thermal-control for some more options if the script isn't for you
