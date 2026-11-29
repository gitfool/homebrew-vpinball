cask "pinready" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "0.32.0"
  sha256 arm:          "898e9db16ddeb2cae5ec3f24c5572602afedb44d9a3347d1169ce78542aeae02",
         intel:        "cfb842992f2a5ff467cff4dc5dfb770d6d49587b40cbc8c9ab10eaac398fd552",
         arm64_linux:  "663ee8564dc30c785644f1294378bb6ddfbe35c629e7c6abc83a60cd22f65234",
         x86_64_linux: "74278355c6c81357a62182ff55783a38e1d211d8837c4ce8d61edc800790190a"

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
