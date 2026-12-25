cask "rom2altsound-gui" do
  os macos: "macos", linux: "linux"
  ext = on_system_conditional macos: "zip", linux: "tar.gz"

  version "0.10.0"
  sha256 arm:          "2d32b9c19d72f170d0289ef3d1fd8ad55e35a4ca0f733246792c7eb62eec85fb",
         intel:        "c5a97aadd9c8fcec5c3d771b0658eca52bb189f9aaec3583c8672c9a931b2f23",
         arm64_linux:  "aa9a96532ce98adcc0ee6cad6970b6d5a34277763327bb789a8521e0ca6b8403",
         x86_64_linux: "ed025d950b78526c4673d47048415319ff4d7ce5f067ebde7cea8b04d72fab72"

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
