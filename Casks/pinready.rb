cask "pinready" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "0.34.5"
  sha256 arm:          "adad3ab6c43b5fdb98b7e20b54f1662a3fd9c6a341189c9bf67a8e9c8018a27c",
         intel:        "2a3414a6accab6e1aaa6541f65d49646c237176aa77ca90d081ff120af6837c6",
         arm64_linux:  "17874713c6a82e3434104c79bc0adca62bd5ecd31968844f88b02eda5626656d",
         x86_64_linux: "9c71adcf98ffd2192aa667f4570561036f61a0cd232eb9bfd6a761db68b0c82b"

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
