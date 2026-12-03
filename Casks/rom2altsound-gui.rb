cask "rom2altsound-gui" do
  os macos: "macos", linux: "linux"
  ext = on_system_conditional macos: "zip", linux: "tar.gz"

  version "0.8.0"
  sha256 arm:          "8c0e9327eef12e08c6ca67aa67cb32206d5d67dd3474e4a038815a37434f923e",
         intel:        "cbea48858521b910084649b1e706f478ecd849cb5ad486f7193778d4a7bcd6da",
         arm64_linux:  "b4044826c5a041a0157b7e2d3271710cf5a390d2d46e3bc64f6428fbf9a6e8b8",
         x86_64_linux: "61fe323703c283e8d900fb167a79691c1dcd2546bc8d0a7b5ec87a47cba2ac3f"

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
