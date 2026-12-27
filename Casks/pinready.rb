cask "pinready" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "0.34.3"
  sha256 arm:          "1c7d2a9b5e268f70bfcf764e47f05043a89f825321bfc414cfdf29ef83f84223",
         intel:        "4d85c15976afcf43284d9ef20e3f85b679c3f0c7977f86886a8c084bb05d8d4e",
         arm64_linux:  "16b3c542fae546b2a41d26971646019bb43a7f8626b786be60d5dfe4bf1a7288",
         x86_64_linux: "22c34a28aafb11c6a1079df287a3570c366db8e961979e7c61bcf458d756fa73"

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
