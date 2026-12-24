cask "pinready" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "0.34.1"
  sha256 arm:          "4799d496763f87e3e41ed462367bb062c0ec95c96b1d224165f3129dc146c3e0",
         intel:        "e5229c2337f7a034b4d5fac4c3f5252dd9c1b154cb2dc0de5f98eec54d083ed8",
         arm64_linux:  "538651f47c8669092980a3037e3738a5bc1c504181fa9165ffe8cbb96eb6c1e0",
         x86_64_linux: "31b6cdd25d7d00a4a2022798391177e9b848ba9ba0988e366c457a8a8f22da24"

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
