# hash-check

Verify a download: SHA-256, SHA-1 and MD5 in one go, and MATCH/MISMATCH against the hash from the website.

Prints SHA-256, SHA-1 and MD5 for a file. Paste the hash from the download page as the second argument and it tells you MATCH or MISMATCH. It works out which algorithm the hash is from its length.

## Usage

```
hash-check ubuntu.iso
hash-check ubuntu.iso 3f1a...e9c2
```

## Notes

- Exit code 1 on mismatch, 0 on match.
- A mismatch means the file is corrupted or is not the file the site published. Download it again.

## Install

Download `hash-check.cmd` (or clone the repo) and run it from a terminal. Put it in a folder that is on your PATH to call it from anywhere. Windows 10 and 11, nothing else to install.

---

Part of a set of small Windows tools. More on [my profile](https://github.com/VwcDev). MIT licensed.
