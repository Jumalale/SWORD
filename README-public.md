# SWORD register

This repository holds the **register and metadata of the SWORD module collection** used by jumalale.ee, not the module data itself.

## Contents

- `sword-manifest-2026-12-22.csv` - 2349 modules: name, type, driver, language, version, license, size, files, description.
- `mods.d-2026-12-22.tar.zst` - frozen snapshot of `~/.sword/mods.d` (14 MB -> 727 KB).
- `restore.sh` - how to restore a full archive.
- `smoke-test.sh` - checks `diatheke` answers after a restore.
- `SHA256SUMS` - checksums of the files above.

## Not in this repository

- The module data (4.6 GB) and the compressed archive (3.4 GB). The archive is kept on the local machine and on the t450 mirror, with sha256 verified. Module data is not published here because the modules carry very different licenses (public domain, CC-BY-NC, copyrighted).
- Before publishing any module, check `Copyright` / `DistributionLicense` in its `.conf`.

## Status

- 2026-12-22: register created; archive `sword-2026-12-22.tar.zst` (3.4 GB, sha256 verified) on t450.
- Restore test: `smoke-test.sh` 7/7 OK (KJV, Est, TSK, StrongsHebrew, StrongsGreek, BDBGlosses, NETnotes).
