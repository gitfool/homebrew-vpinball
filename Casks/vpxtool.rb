cask "vpxtool" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "0.40.7"
  sha256 arm:          "b30dad71e36612e566d3798eeb70d759e2fa083131c261b2d509ab2d7c57dd91",
         intel:        "1132d94a5425b3c0086b9cd8c582bd691e6c467d3e5d69da1cd669b4c724bba5",
         arm64_linux:  "fde6e79a6e46e27bf452c8c6ebff5b44dee4a162b910145e43bc72b673e77d02",
         x86_64_linux: "27e555290a54aabb069208168bb61c3d2186ee8d50a0c7a38d90a5d518d7e5f6"

  on_macos do
    postflight_steps do
      run "xattr", args: ["-d", "com.apple.quarantine", "{{HOMEBREW_PREFIX}}/bin/vpxtool"]
    end
  end

  url "https://github.com/francisdb/vpxtool/releases/download/v#{version}/vpxtool-#{os}-#{arch}-v#{version}.tar.gz"
  name "vpxtool"
  desc "Terminal based frontend and utilities for Visual Pinball"
  homepage "https://github.com/francisdb/vpxtool"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "vpxtool"

  zap trash: [
    "~/.config/vpxtool",
    "~/Library/Application Support/vpxtool",
  ]
end
