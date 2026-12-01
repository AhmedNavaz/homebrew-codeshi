# Cask for the personal tap AhmedNavaz/homebrew-codeshi (copy this file to Casks/codeshi.rb in that repo).
# Install: brew tap AhmedNavaz/codeshi && brew trust AhmedNavaz/codeshi && brew install --cask codeshi
# Checksums come from the release's SHA256SUMS.txt. Update version and both sha256 values per release.
cask "codeshi" do
  version "1.2.0"

  on_arm do
    sha256 "8623119d69c121db7eb5a2c58d47d76d934a9635bd3b67ba9e377b68d602aa89"

    url "https://github.com/AhmedNavaz/codeshi/releases/download/v#{version}/Codeshi-#{version}-mac-apple-silicon.zip"
  end
  on_intel do
    sha256 "65c1ba3693f3bfc4c8bd8ca3189ae3702ff1d01628f83fb6e79524c652127235"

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
