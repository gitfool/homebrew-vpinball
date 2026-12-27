cask "pinready" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "0.34.4"
  sha256 arm:          "43b3307dc874f9346e2ccdd8206fc8a81256cdf29d7c349b1dab5831d072e187",
         intel:        "e344544ac36a67c2afdc81f71a9251b07fc397617249cacba1d30696540ec09b",
         arm64_linux:  "82b1ba65f4e6473b0a4a051767238dd6305f6816acb4ffe3d12abc2d69f840f0",
         x86_64_linux: "41fc7189f9c9147e2a768d9ed97f5606d795357333a62abf0544c9bdf268686c"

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
