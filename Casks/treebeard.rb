cask "treebeard" do
  version "0.2.0"
  sha256 "PLACEHOLDER_SHA256"

  desc "Isolating AI wizards that should know better - Ephemeral Git worktree environments with FUSE overlay filesystem"
  homepage "https://github.com/divmain/treebeard"
  
  # URL will be dynamically updated by automation
  url "https://github.com/divmain/homebrew-treebeard/releases/download/v0.2.0/treebeard-aarch64-apple-darwin.tar.gz"
    
  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64
  
  # Install binary to /opt/homebrew/bin
  binary "treebeard"

  uninstall delete: "#{HOMEBREW_PREFIX}/bin/treebeard"

  caveats <<~EOS
    Treebeard requires macFUSE for FUSE overlay filesystem support.
    
    Install macFUSE:
      brew install --cask macfuse
    
    After installing macFUSE, you may need to approve the kernel extension in:
      System Settings > Privacy & Security
      
    See the Treebeard documentation for more information:
      https://github.com/divmain/treebeard
  EOS

  # Auto-update check using GitHub releases
  livecheck do
    url :homepage
    strategy :github_latest
  end
end
