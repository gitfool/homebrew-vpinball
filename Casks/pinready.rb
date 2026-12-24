cask "pinready" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "0.34.2"
  sha256 arm:          "70cacd3e48a628f9a99bc45c3b8085d3fde30e8bcde8cff1101cefc2abd0db6f",
         intel:        "18a1ac3c8fb7ba467b6a84f7fc9ed435e64f114d0ebfe52be189f61a943a280c",
         arm64_linux:  "37a5de3bd87bdb690df09144c20678cbd64c87da7f9ee58882967059cf3d9853",
         x86_64_linux: "146908e44058a02d10bc41e6da62ea669beb082cd652f7869336c36776c71cf6"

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
