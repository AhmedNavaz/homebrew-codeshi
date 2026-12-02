# Cask for the personal tap AhmedNavaz/homebrew-codeshi (copy this file to Casks/codeshi.rb in that repo).
# Install: brew tap AhmedNavaz/codeshi && brew trust AhmedNavaz/codeshi && brew install --cask codeshi
# Checksums come from the release's SHA256SUMS.txt. Update version and both sha256 values per release.
cask "codeshi" do
  version "1.3.0"

  on_arm do
    sha256 "0540b4f695a36e79a897a97f0bea685a438e92f6c047aa03e85963eba04ed7aa"

    url "https://github.com/AhmedNavaz/codeshi/releases/download/v#{version}/Codeshi-#{version}-mac-apple-silicon.zip"
  end
  on_intel do
    sha256 "76d6eafbc4a5bec0ca715b96573e5ee1857fd26854260f0b3acc3ee5baa49a2a"

    url "https://github.com/AhmedNavaz/codeshi/releases/download/v#{version}/Codeshi-#{version}-mac-intel.zip"
  end

  name "Codeshi"
  desc "Claude Code, Codex, Gemini and local models in one conversation"
  homepage "https://codeshi.dev/"

  depends_on :macos

  app "Codeshi.app"

  zap trash: [
    "~/.local/share/throughline",
    "~/Library/Application Support/AI Relay",
    "~/Library/Application Support/Codeshi",
    "~/Library/Application Support/Throughline",
    "~/Library/Caches/local.throughline.desktop",
    "~/Library/Preferences/local.throughline.desktop.plist",
    "~/Library/Saved Application State/local.throughline.desktop.savedState",
  ]
end
