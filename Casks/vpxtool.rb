cask "vpxtool" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "0.40.6"
  sha256 arm:          "81cf273f3f5e744fcb926d244d93982b8194e1cb91a395bccb5d048430ff39d7",
         intel:        "96460ed62a4c63269246880378e9148765e6c1e5c2a2be687981ee0b8c753233",
         arm64_linux:  "43b6b27c3434840cab2999d60c7e5400b6e32ad563d6c7cc8e933a944a46e0b0",
         x86_64_linux: "0004ebf6b2a1b3af59153374fc4e01626b926e729dc7fe27b0b9333ea76cc85c"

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
