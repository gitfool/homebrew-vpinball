cask "vpxtool" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "0.40.5"
  sha256 arm:          "bfff06c6c8e11b953887feaa4fa3a2353f764ecdc0a29afd6c34f2640167afcc",
         intel:        "481ee86de2fec3d8577ce55a5d36992da2df6259370a221c6ad53bdb07554608",
         arm64_linux:  "92973210650c21b092237292dfa682e7ff2beb24d2dd3135f20f19fd55d3983e",
         x86_64_linux: "739045ba035367e09f8c19d23fc7284cf67abe7eff7abef7660b0cd34bb159a9"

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
