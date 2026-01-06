# Contributing to homebrew-treebeard

This repository contains the Homebrew tap definition for Treebeard.

## How Updates Work

This tap is automatically updated when new versions of Treebeard are released:

1. A new Git tag (e.g., `v0.2.0`) is pushed to the main `divmain/treebeard` repository
2. GitHub Actions builds the release and uploads the asset
3. The release workflow triggers an update to this tap repository via `repository_dispatch`
4. A GitHub Actions workflow in this repository downloads the asset, calculates checksum, and updates the cask definition

## Manual Updates

If automatic updates fail, manual updates can be performed:

1. Download the latest release from the [Treebeard releases page](https://github.com/divmain/treebeard/releases)
2. Calculate the SHA256 checksum:
   ```bash
   shasum -a 256 treebeard-aarch64-apple-darwin.tar.gz
   ```
3. Update the version and sha256 in `Casks/treebeard.rb`
4. Test the installation:
   ```bash
   brew uninstall treebeard
   brew install --build-from-source ./Casks/treebeard.rb
   ```

## Testing Changes

Always test changes before committing:

```bash
# Test local changes
brew uninstall treebeard 2>/dev/null || true
brew install --build-from-source ./Casks/treebeard.rb
```

## Issues

Issues should be reported in the main [Treebeard repository](https://github.com/divmain/treebeard/issues).

## Architecture

### Supported Platforms

The cask currently supports:
- **Apple Silicon (ARM64)** only (`aarch64-apple-darwin`)
- macOS 15 (Sequoia) or later

Homebrew automatically selects the appropriate binary for the current architecture.

### Binary Distribution

- Binaries are built from Rust source in the main treebeard repository
- Release assets are uploaded to GitHub releases of the main repository
- This tap repository mirrors the binaries in its own releases for caching
- This tap repository contains only the cask definition and automation

### Release Workflow

The automated release process:

1. **Source Repository** (`divmain/treebeard`):
   - Tag push triggers `.github/workflows/release.yml`
   - Builds cross-platform release assets
   - Uploads to treebeard GitHub releases
   - Dispatches event to homebrew-treebeard

2. **Tap Repository** (`divmain/homebrew-treebeard`):
   - Receives `repository_dispatch` event
   - Downloads asset from treebeard releases
   - Calculates SHA256 checksum
   - Creates release with binary artifact
   - Updates cask definition with version, SHA256, and URL
   - Commits changes automatically
