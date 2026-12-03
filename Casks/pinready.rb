cask "pinready" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "0.32.1"
  sha256 arm:          "5defbf60df950e39db1e0f67c27fa7e42675d6c940e52aee06639d31feef9eb8",
         intel:        "f9bfb8d4eb1055943c835316752f68e45fb3e00b778f6c2b5cf32484a4b7235d",
         arm64_linux:  "34affd972766a148497d1a30344e86ce2c63a31c6171474bf44c48689d0b3bb3",
         x86_64_linux: "4de94f58d2db918c27e302d09cac49f0798acfb5ee4bed612b3abaeb4ccd4131"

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
