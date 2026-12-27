cask "rom2altsound-gui" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "0.10.2"
  sha256 arm:          "31872f9d47a5b3dcc5963b6990b44f1fa484a08f5e6c1c4aef032d5558d49e9c",
         intel:        "5910f8a6abcfe592656ae4d20a4d675dcfb2256e644baa0929864b0c5c20d1cd",
         arm64_linux:  "cbc815855ccb0ae98599e5aaace863139695804f8658b7c994ce2c919b958746",
         x86_64_linux: "e7eba9e84b8d035638e1aac11f2f2f0fe15599c0f87afd4788cd75779b332bba"

  on_macos do
    app "rom2altsound.app"
    binary "#{appdir}/rom2altsound.app/Contents/MacOS/rom2altsound-gui", target: "rom2altsound-gui"

    postflight_steps do
      run "xattr", args: ["-d", "com.apple.quarantine", "{{appdir}}/rom2altsound.app"]
    end
  end
  on_linux do
    binary "rom2altsound-gui"
  end

  url "https://github.com/Le-Syl21/rom2altsound/releases/download/v#{version}/rom2altsound-gui-#{os}-#{arch}.tar.gz"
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
