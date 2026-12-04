cask "rom2altsound-gui" do
  os macos: "macos", linux: "linux"
  ext = on_system_conditional macos: "zip", linux: "tar.gz"

  version "0.9.0"
  sha256 arm:          "9f28fe3091b9fe96e07e1ced13f7f89e5bd378cccf8120600a98e2f4836f6f74",
         intel:        "06f1b52e5e9c1ba415752e794d009c14461fa4bab65eb7aab192e305999f1d26",
         arm64_linux:  "454bb57b7c6c5532d3c14a630f8090be1ee29dd636559e7c7f181e4890cf07f6",
         x86_64_linux: "a25ee903a5c3e3005edb3ed7d05572f980b7d3fb77587baffa900024f3ef0785"

  on_macos do
    arch arm: "arm64", intel: "x86_64"

    app "rom2altsound.app"
    binary "#{appdir}/rom2altsound.app/Contents/MacOS/rom2altsound-gui", target: "rom2altsound-gui"

    postflight_steps do
      run "xattr", args: ["-d", "com.apple.quarantine", "{{appdir}}/rom2altsound.app"]
    end
  end
  on_linux do
    arch arm: "aarch64", intel: "x86_64"

    binary "rom2altsound-gui"
  end

  url "https://github.com/Le-Syl21/rom2altsound/releases/download/v#{version}/rom2altsound-gui-#{os}-#{arch}.#{ext}"
  name "rom2altsound GUI"
  desc "Extract every sound of a PinMAME ROM for AltSound (GUI)"
  homepage "https://github.com/Le-Syl21/rom2altsound"

  livecheck do
    url :url
    strategy :github_latest
  end

  zap trash: [
    "~/.cache/rom2altsound",
    "~/Library/Caches/rom2altsound",
  ]
end
