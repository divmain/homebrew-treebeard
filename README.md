# homebrew-treebeard

Homebrew tap for [Treebeard](https://github.com/divmain/treebeard) - ephemeral Git worktree environments with FUSE overlay filesystem for isolating AI coding tools.

## Installation

```bash
# Add the tap
brew tap divmain/treebeard

# Install Treebeard
brew install treebeard
```

## Prerequisites

Treebeard requires **macFUSE** for FUSE overlay filesystem support:

```bash
brew install --cask macfuse
```

After installing macFUSE, you'll need to approve the kernel extension in **System Settings → Privacy → Security**.

## Usage

Create a new branch environment:

```bash
treebeard branch feature-xyz
```

This creates an ephemeral Git worktree with copy-on-write overlay for ignored files, allowing you to experiment freely without affecting your main repository.

### Common Commands

```bash
# List active sessions
treebeard list

# Clean up a specific branch
treebeard cleanup feature-xyz
```

## Updating

```bash
brew upgrade treebeard
```

## Documentation

See the [main Treebeard repository](https://github.com/divmain/treebeard) for:
- Full feature documentation
- Configuration options (~/.config/treebeard/config.toml)
- Troubleshooting guide
- Architecture details

## License

This tap repository is licensed under the MIT License. See [LICENSE](LICENSE) for details.

Treebeard itself has its own license - see the main repository for details.
