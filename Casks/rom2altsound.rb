cask "rom2altsound" do
  os macos: "macos", linux: "linux"
  ext = on_system_conditional macos: "tar.gz", linux: "tar.gz"

  version "0.10.0"
  sha256 arm:          "2305e3d2a23fbcdfcc9bf3c4707160b5466e5a2f0866f5b753144a9ff57e03ee",
         intel:        "76ea3b4ae434dea128e622f26d89c16e90f0ceaf467e8b7874df840ceaec7069",
         arm64_linux:  "359e7f85736eaf67166f6c43702d8fad7d5dbfd462e6c00c8f8bc5ee1949b4ae",
         x86_64_linux: "a3ff4033f2e70a76b951df250b200bf3ed40d162d2adbbdfcdb5ddababbe0468"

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
