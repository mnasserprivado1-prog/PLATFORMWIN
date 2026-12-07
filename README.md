# Maternal Platform — Windows EXE

This repository builds a Windows installer (`.exe`) for the Maternal Platform website.

## Files to upload to the GitHub repository root

- All files from this project ZIP
- `htdocs_updated.rar` (the website archive)

Keep the archive named exactly `htdocs_updated.rar`.

## Build

1. Upload the files to a GitHub repository.
2. Open **Actions**.
3. Select **Build Maternal Platform EXE**.
4. Click **Run workflow**.
5. When it finishes, download the artifact **Maternal-Platform-Windows-Setup**.
6. Extract the artifact ZIP and run the `.exe` installer.

## Installer wizard

The installer is branded **Maternal Platform**, uses the supplied department logo as its app icon, allows choosing the installation folder, and includes a special-thanks checklist:
- DR MANAL SALAH
- DR NOURA RAMDAN

## Notes

- The workflow extracts the website from `htdocs_updated.rar`; it does not upload the RAR contents into the installer as a separate step.
- The generated installer is for 64-bit Windows.
- Google sign-in and any remote services still require an internet connection.
