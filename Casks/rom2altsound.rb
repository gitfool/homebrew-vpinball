cask "rom2altsound" do
  os macos: "macos", linux: "linux"
  ext = on_system_conditional macos: "tar.gz", linux: "tar.gz"

  version "0.8.0"
  sha256 arm:          "61a7b76ee071924d065f06972437b44ab818354e85348e27fa607d22cffeb0d5",
         intel:        "befed6008fc5fb8a7d3028cdd8ba9ef9ce3500497d019adac82be55bcd1efc73",
         arm64_linux:  "056519c884307e2ef1e4fa24543ee8ed3e3fc593bc10a1cf8d55723a64679b1f",
         x86_64_linux: "3bbf38c10791bfc3e90a96cfb1677096b0948d145b74838c81363b47d086b680"

  on_macos do
    arch arm: "arm64", intel: "x86_64"

    postflight_steps do
      run "xattr", args: ["-d", "com.apple.quarantine", "{{HOMEBREW_PREFIX}}/bin/rom2altsound"]
    end
  end
  on_linux do
    arch arm: "aarch64", intel: "x86_64"
  end

  url "https://github.com/Le-Syl21/rom2altsound/releases/download/v#{version}/rom2altsound-#{os}-#{arch}.#{ext}"
  name "rom2altsound"
  desc "Extract every sound of a PinMAME ROM for AltSound"
  homepage "https://github.com/Le-Syl21/rom2altsound"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "rom2altsound"

  zap trash: [
    "~/.cache/rom2altsound",
    "~/Library/Caches/rom2altsound",
  ]
end
