# 🖥️ discdiag

> Interactive disk health diagnostic tool for Linux

discdiag is a terminal UI for checking hard drive and SSD health using SMART data. Select a disk with arrow keys and get a colour-coded report in seconds.

![Platform](https://img.shields.io/badge/platform-Linux-blue)
![Python](https://img.shields.io/badge/python-3.8%2B-blue)
![License](https://img.shields.io/badge/license-MIT-green)
![Version](https://img.shields.io/badge/version-1.0.7-brightgreen)

---

## Preview

```
 ____  _          ____  _
|  _ \(_)___  ___|  _ \(_) __ _  __ _
| | | | / __|/ __| | | | |/ _` |/ _` |
| |_| | \__ \ (__| |_| | | (_| | (_| |
|____/|_|___/\___|____/|_|\__,_|\__, |
                                |___/
          v1.0.7  |  Disk Health Diagnostic

┌──────────────────── SELECT DISK ─────────────────────┐
│ #   Device     Model                        Size  Type │
│ > 1 sda        WDC WD120EMFZ-11A6JA0       12.0T HDD  │
│   2 sdb        Samsung SSD 870 EVO         1.0T  SSD  │
└───────────────────────────────────────────────────────┘
         ↑↓ Navigate   ENTER Select   Q Quit
```

```
┌──────────────────── DRIVE REPORT — /dev/sda ──────────────────────┐
│ DEVICE INFO                                                        │
│ Device                    /dev/sda                                 │
│ Model                     WDC WD120EMFZ-11A6JA0                    │
│ Serial                    XXXXXXXXXX                               │
│ Capacity                  12.0 TB                                  │
│ Space Used                8.7 TB  (72%)                            │
│ Space Available           3.2 TB                                   │
│ Interface                 SATA                                     │
│ Type                      HDD                                      │
│ ────────────────────────────────────────────────────────────────── │
│ HEALTH SUMMARY                                                     │
│ STATUS                    ✔  PASSED                                │
│ Temperature               27°C                                     │
│ Power-On Hours            6,793 h  (0.8 years)                     │
│ Power Cycles              81                                       │
│ ────────────────────────────────────────────────────────────────── │
│ SMART ATTRIBUTES                                                   │
│ Reallocated Sectors       0                                        │
│ Current Pending Sectors   0                                        │
│ Offline Uncorrectable     0                                        │
└────────────────────────────────────────────────────────────────────┘
```

---

## Features

- Arrow-key disk selector with model, size, and type (HDD / SSD / NVMe)
- Colour-coded overall status: ✔ PASSED / ⚠ WARNING / ✘ FAILED
- Disk space usage (used, available, percentage)
- Temperature with colour thresholds (normal / yellow ≥45°C / red ≥60°C)
- Power-on hours, power cycles
- Full SMART attribute table — reallocated sectors, pending sectors, uncorrectable errors, and more
- NVMe support — available spare, media errors, data written, unsafe shutdowns
- Last self-test result
- Scrollable results with PgUp / PgDn
- **B** to go back to disk selection without quitting

---

## Install

### Quick install (recommended)

```bash
curl -fsSL https://armanispiryan.com/apt/install-discdiag.sh | sudo bash
```

This adds the apt repository and installs discdiag. After that, updates come through `sudo apt upgrade`.

### Manual apt setup

```bash
echo "deb [trusted=yes] https://armanispiryan.com/apt ./" | sudo tee /etc/apt/sources.list.d/armanispiryan.list
sudo apt update
sudo apt install discdiag
```

### Direct .deb download

Download the latest `.deb` from [Releases](../../releases) and install:

```bash
sudo dpkg -i discdiag_1.0.7_all.deb
sudo apt install -f
```

---

## Usage

```bash
sudo discdiag
```

Root is required to read SMART data.

### Navigation

| Key | Action |
|-----|--------|
| `↑` / `↓` or `j` / `k` | Navigate |
| `Enter` | Select disk |
| `PgUp` / `PgDn` | Scroll results |
| `B` | Back to disk selection |
| `Q` / `Esc` | Quit |

---

## Requirements

- Linux (Ubuntu, Debian, and derivatives)
- Python 3.8+
- `smartmontools` (installed automatically as a dependency)

---

## How it works

discdiag calls `smartctl` from the `smartmontools` package to read SMART data from your drives. It uses `lsblk` to enumerate physical disks and find mounted partitions, and `df` to calculate disk usage. The entire UI is built with Python's built-in `curses` module — no external dependencies.

---

## Building from source

```bash
git clone https://github.com/YOUR_USERNAME/discdiag.git
cd discdiag
chmod +x build_deb.sh
./build_deb.sh
sudo dpkg -i discdiag_1.0.7_all.deb
```

---

## License

MIT — do whatever you want with it.
