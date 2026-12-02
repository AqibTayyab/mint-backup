<div align="center">

<img src="assets/banner.svg" alt="mint-backup: Safe, verified backups for Linux Mint in one command." width="100%">

**Timestamped archives, a checksum for each, automatic cleanup of old copies, and an optional weekly schedule.**

![license: MIT](https://img.shields.io/badge/license-MIT-3fb950?style=flat-square) ![platform: Linux Mint 22](https://img.shields.io/badge/platform-Linux%20Mint%2022-87cf3e?style=flat-square&logo=linuxmint&logoColor=white) ![python: 3, no dependencies](https://img.shields.io/badge/python-3,%20no%20dependencies-3776ab?style=flat-square&logo=python&logoColor=white) ![originals: never touched](https://img.shields.io/badge/originals-never%20touched-blue?style=flat-square)

[Install](#install) · [Usage](#what-it-does) · [License](#license) · [Issues](https://github.com/AqibTayyab/mint-backup/issues)

</div>

---

## ✨ Highlights

- 📦 **One command:** `mint-backup run` packs Documents, Downloads and Pictures (or any `--source`)
- ✅ **Verified:** SHA-256 checksum saved and the archive is re-read to prove it is intact
- 🧹 **Keeps only the newest N** backups, never deletes or changes your originals
- 💾 **Checks free space first** and refuses to write to an unmounted external drive
- ⏰ **Optional schedule:** `mint-backup install` sets up a systemd timer with a desktop notification

<details open>
<summary><b>Sample output (real run in a sandbox, shortened paths)</b></summary>

```console
$ mint-backup run --source ~/Documents
Backing up 1 files (6 B) from: ~/Documents
Created ~/Backups/mint-backup/mint-backup-20261203-030223.tar.gz (228 B)
Verify: OK, 1 entries, checksum matches

$ mint-backup list
Backups in ~/Backups/mint-backup:
  mint-backup-20261203-030223.tar.gz       228 B   2026-12-03 03:02
```

</details>

---

Simple, safe backups for Linux Mint: timestamped archives, a checksum for each one, automatic cleanup of old copies, and an optional weekly schedule.

It never deletes or changes your original files. It only creates and removes its own backup files in the backup folder.

## What it does

- Packs `~/Documents`, `~/Downloads` and `~/Pictures` into `mint-backup-YYYYMMDD-HHMMSS.tar.gz`. A default folder that does not exist is skipped.
- Saves a SHA-256 checksum next to each archive, then re-reads the archive to confirm it is not damaged.
- Keeps only the newest 5 backups (change with `--keep`).
- Skips cache folders (`__pycache__`, `node_modules`, `.cache`, `Trash`) and never backs up its own backup folder.
- Checks free disk space first and stops if there is not enough.
- Can run automatically with a systemd user timer and sends a desktop notification when it finishes or fails.

Default backup folder: `~/Backups/mint-backup`. **A backup on the same drive as your files does not protect you from a drive failure**, so point `--dest` at an external drive, for example `--dest /media/YOUR-USER/MY-DRIVE/Backup`. You can also set the `MINT_BACKUP_DEST` environment variable.

If the destination is on a removable drive (`/media/...`, `/run/media/...` or `/mnt/...`) that is not mounted, the backup stops with a clear message and a desktop notification. It never writes to the internal disk by mistake.

Each backup is a full copy, so with `--keep 5` the drive holds up to 5 full copies. Check the size with `mint-backup run --dry-run` first and lower `--keep` if Downloads or Pictures are large.

## Install

```bash
git clone https://github.com/AqibTayyab/mint-backup.git
cd mint-backup
./install.sh
```

Requires Python 3 (already included in Linux Mint). No other packages.

## Usage

| Command | What it does |
|---|---|
| `mint-backup run --dry-run` | Shows how many files and how much data would be backed up. Writes nothing. |
| `mint-backup run` | Makes a backup now. |
| `mint-backup list` | Lists backups with size and date. |
| `mint-backup verify` | Checks every backup is readable and matches its checksum. |
| `mint-backup restore` | Extracts the latest backup into `~/mint-backup-restore`. |
| `mint-backup install` | Turns on automatic weekly backups. |
| `mint-backup status` | Shows the latest backup and whether automatic backups are on. |
| `mint-backup uninstall` | Turns off automatic backups. Existing backups are kept. |

### Options

- `--source PATH` folder or file to back up. Repeat it for more than one. Default is Documents, Downloads and Pictures.
- `--dest PATH` where backups go. Default is `~/Backups/mint-backup` (or `$MINT_BACKUP_DEST`).
- `--keep N` how many backups to keep. Default is 5.
- `--every daily|weekly|monthly` schedule for `install`. Default is weekly.
- `--to PATH` restore folder for `restore`.

### Examples

```bash
# Back up only Documents and keep 10 copies
mint-backup run --source ~/Documents --keep 10

# Automatic daily backups of Documents
mint-backup install --every daily

# Restore a specific backup to a chosen folder
mint-backup restore mint-backup-20261113-030457.tar.gz --to ~/restored
```

## Restoring

`restore` always extracts into a separate folder, so your current files are never overwritten. Look through the restored folder and copy back what you need. Paths inside the archive are relative to your home folder (for example `Documents/notes.txt`).

## Automatic backups

`mint-backup install` (it saves your `--dest` and `--source` choices into the timer) creates two files in `~/.config/systemd/user/`: `mint-backup.service` and `mint-backup.timer`. The timer uses `Persistent=true`, so if the laptop was off at the scheduled time, the backup runs the next time it is on. To preview the files without installing: `mint-backup install --dry-run`.

Check the schedule: `systemctl --user list-timers mint-backup.timer`
See the last run: `journalctl --user -u mint-backup.service -n 20`

## Tested and not tested

Tested in a sandbox: backup creation, retention, checksum verification (including a deliberately corrupted file), restore, dry run, the generated systemd files, skipping missing folders, and the unmounted-drive check.
Not tested yet: writing to an NTFS-formatted external drive, the real systemd timer, and the desktop notification. After `mint-backup install`, run `mint-backup status` and confirm the timer shows up.

## Limits

- It saves files only. It is not a full-system image and does not back up installed programs or system settings.
- Automatic backups to an external drive only work while it is plugged in and mounted. If it is missing, the run is skipped and you get a notification. Because the timer is persistent, the backup runs the next time the drive is available and the timer fires.
- Backups on the same drive as the originals would not protect against drive failure, so use an external drive for `--dest`.
- Symbolic links and special files are skipped.

## Uninstall

```bash
mint-backup uninstall   # turns off automatic backups (backups are kept)
./uninstall.sh          # removes the command
```

## License

MIT. See [LICENSE](LICENSE).

---

---

---

<div align="center">

<sub>Made by [Muhammad Aqib Tayyab](https://github.com/AqibTayyab) · Something behave differently on your laptop? [Open an issue](https://github.com/AqibTayyab/mint-backup/issues) · ⭐ A star helps other Mint users find it</sub>

</div>
