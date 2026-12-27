cask "rom2altsound-gui" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "macos", linux: "linux"
  ext = on_system_conditional macos: "zip", linux: "tar.gz"

  version "0.10.1"
  sha256 arm:          "e27434a9b9016855024235d07cec46421bb8ba16c79ccbb0139c15853dd76709",
         intel:        "e5a400a49e6973f8269ab78f4e25fd62ad2ed0dd1ec0fa186d9d0d3e6ae73f66",
         arm64_linux:  "14ae0cad50dab9f5e33bfa926fcf1b8a59bde442eba9255e4b64d4814377e074",
         x86_64_linux: "7c308c40b878d2573526f82bd5df300585e4573aa5ba5415362ff1fa591d2c1f"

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
