# bpkg
bpkg (pronounced B-package) is a package manager for any bkd applications (and more!)
Once installed, packages that you want to download are pulled from the pkglist file (/home/user/.bkd/pkgs/*.pkglist).

PR to add more applications.

## Usage
bpkg [package] # Install a package
bpkg -u [package] # Look for updates to already installed packages in installed.pkglist and applies them
bpkg -s [package] # Update global package list (s for sync)
bpkg -r [package] # Remove a package (r for remove)
bpkg -f [package] # Search for a package in the pkglist (f for find)
bpkg -l # List all installed packages
bpkg --upgrade # Upgrade bpkg itself
bpkg -h # Show help

## pkglist info

.pkglist files are files used by bpkg stored in /home/user/.bkd/pkgs/ containing an up-to-date list of repositories and packages. To update your global pkglist, run `bpkg -s`. When you install an application, it's metadata (name and version) goes into installed.pkglist. Each package you have installed has it's metadata periodically checked against the pkglist whenever you run a bpkg command (default is every 72 hours) to ensure that the package is up-to-date. The current list of all applications that can be installed through bpkg (global pkglist) is stored in the *bpkg.pkglist file. Periodically (default is every 7 days), the pkglist on your system is checked for updates against a remote repository and is updated accordingly.

### pkglist format
The pkglist files use the following format:
```
name:version:description:url
```

There should be 2 pkglist files:
- bpkg.pkglist
- installed.pkglist

## Installation

To install bpkg, run the following command:
```bash
./install.sh
```

## Updating
If bpkg is updated, you can update it by running `bpkg --upgrade`. bpkg checks itself for updates at the same time that the global pkglist is checked for updates, and will notify you if an update is available the next time you run bpkg.