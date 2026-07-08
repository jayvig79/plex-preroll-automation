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

Clone the repository.

```bash
git clone https://github.com/<yourusername>/plex-preroll-automation.git
cd plex-preroll-automation
```

Copy the example configuration.

```bash
cp config.env.example config.env
```

Edit:

```text
config.env
```

Configure:

- PREROLL_DIR
- SCRIPT_DIR
- PLEX_URL
- PLEX_TOKEN

Make the scripts executable.

```bash
chmod +x *.sh
```

Generate the initial preroll list.

```bash
./generate_prerolls.sh
```

Update Plex.

```bash
./update_plex_prerolls.sh
```

(Optional) Configure cron.

Example:

```cron
*/5 * * * * /path/to/plex-preroll-automation/watch_prerolls.sh >/dev/null 2>&1
```

---

## Configuration

| Variable | Description |
|-----------|-------------|
| PREROLL_DIR | Folder containing preroll videos |
| SCRIPT_DIR | Folder containing these scripts |
| PLEX_URL | Plex server URL |
| PLEX_TOKEN | Plex API token |
| PREROLL_FILE | Generated preroll list |

---

## Usage

Add a new preroll.

```
Marvel.mp4
```

Wait for the watcher to detect the change.

Plex is automatically updated.

Nothing else required.

---

## Project Structure

```
plex-preroll-automation/

config.env.example

generate_prerolls.sh
watch_prerolls.sh
update_plex_prerolls.sh

README.md
LICENSE
.gitignore
```

---

## License

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

This project was inspired by the desire to eliminate the manual process of maintaining Plex prerolls and automate the entire workflow through the Plex API.

---

## Author

Jason Viglione

GitHub:
https://github.com/jayvig79