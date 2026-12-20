cask "pinready" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "0.33.1"
  sha256 arm:          "008da622742a2b0eeaf8e0c6f12150d8d10463e21bc42670dbfa6fc16dc4bcda",
         intel:        "ec77d8d91883805045e716b44203465499bfbdf08248c954de2d8282fba7d102",
         arm64_linux:  "4be3217b800e24ee8d2fba0178d8b606f223e1f8dbe660e402380eed9131b815",
         x86_64_linux: "c6138d61cdb4e7d58df0c68124fdc117174cae23b2da66223d167b0983eb8474"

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
