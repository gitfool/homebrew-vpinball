cask "pinready" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "0.32.2"
  sha256 arm:          "bad27fdd393eb9994c03a99b67c9224f63137280cfbd908fee94fd8494835a88",
         intel:        "9b67b5272f3178fd2d2188fafa4995ae49fa3a9d97436a1ab9e35dc4404272dd",
         arm64_linux:  "ec8f8867f0cbb327393207e7bd4dd0306a16374dd9d649330bc08ff1d1820a3f",
         x86_64_linux: "5717bac9e8300f45b72f7d9ebba25087128d230a25bfc5ee46f53a71d5e20d63"

  on_macos do
    postflight_steps do
      run "xattr", args: ["-d", "com.apple.quarantine", "{{HOMEBREW_PREFIX}}/bin/pinready"]
    end
  end

  url "https://github.com/Le-Syl21/PinReady/releases/download/v#{version}/pinready-#{os}-#{arch}.tar.gz"
  name "pinready"
  desc "Cross-platform configurator and launcher for Visual Pinball"
  homepage "https://github.com/Le-Syl21/PinReady"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "pinready"

  zap trash: [
    "~/.local/share/pinready",
    "~/Library/Application Support/pinready",
  ]
end
