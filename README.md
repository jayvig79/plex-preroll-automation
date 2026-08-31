# Plex Preroll Automation

Automatically keep your Plex Cinema Trailers preroll list synchronized with a folder.

Simply add, remove, rename, or replace preroll videos in your preroll directory and this project will automatically:

- Detect changes
- Regenerate Plex's semicolon-separated preroll list
- Update Plex through the Plex API
- Require zero manual editing of Plex settings

---

## Features

- Automatic folder monitoring
- Automatic preroll list generation
- Automatic Plex API updates
- Configuration through a single `config.env` file
- Lightweight Bash scripts
- No Docker required
- Cron-friendly

---

## Quick Start

```bash
git clone https://github.com/Studio79/plex-preroll-automation.git
cd plex-preroll-automation
chmod +x install.sh
./install.sh
```

---

## How it Works

```
Prerolls Folder
        │
        ▼
watch_prerolls.sh
        │
        ▼
generate_prerolls.sh
        │
        ▼
plex_prerolls.txt
        │
        ▼
update_plex_prerolls.sh
        │
        ▼
Plex Server
```

---

## Requirements

- Plex Media Server
- Bash
- curl
- Cron
- Plex API Token

---

## Installation

If you followed the Quick Start above, continue here.

Run the installer:

```bash
git clone https://github.com/jayvig79/plex-preroll-automation.git
cd plex-preroll-automation
```

Make the installer executable.

```bash
chmod +x install.sh
```

Run the installer.

```bash
./install.sh
```

The installer will:

- Prompt for your preroll directory
- Prompt for your Plex server URL
- Prompt for your Plex API token
- Create `config.env`
- Make all scripts executable
- Optionally generate the initial preroll list
- Optionally update Plex
- Display instructions for enabling automatic monitoring with cron

---

## Configuration

| Variable | Description |
|-----------|-------------|
| PREROLL_DIR | Folder containing preroll videos |
| PLEX_URL | Plex server URL |
| PLEX_TOKEN | Plex API token |

---

## Automatic Monitoring

To keep Plex synchronized automatically, schedule the watcher with cron.

Example:

```cron
*/5 * * * * /path/to/plex-preroll-automation/watch_prerolls.sh >/dev/null 2>&1
```

Replace `/path/to/plex-preroll-automation` with the directory where you installed the project.

The watcher will:

- Detect when preroll `.mp4` files are added, removed, renamed, or replaced
- Regenerate the preroll list
- Update Plex automatically through the Plex API

No manual intervention is required after cron is configured.

---

## Usage

1. Copy a new `.mp4` preroll into your preroll folder.

Example:

```
Marvel.mp4
```

The watcher detects the change, regenerates the preroll list, and updates Plex automatically.

No manual intervention is required.

---

## Project Structure

```
plex-preroll-automation/

├── install.sh
├── generate_prerolls.sh
├── update_plex_prerolls.sh
├── watch_prerolls.sh
├── config.env.example
├── README.md
├── LICENSE
└── .gitignore
```

---

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

This project was inspired by the desire to eliminate the manual process of maintaining Plex prerolls and automate the entire workflow through the Plex API.

---

## Author

A Studio79 project by Jason Viglione

GitHub: **@jayvig79**
