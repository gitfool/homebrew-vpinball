cask "rom2altsound" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "0.10.2"
  sha256 arm:          "8a5592eafe4516676e8ba4b1846ff2026227036a50abb8c4803d2b17a8b8deaa",
         intel:        "ce64760d774c1d95055d605a48714be4391efca91fdb1023d6f0285817e006fb",
         arm64_linux:  "271403afac935968885fd1183d5fa29a2eea6baa1ad2b9e2415f499272a49461",
         x86_64_linux: "699aac120aa862305194c22990c106608384dc694c57a4b219b3bc86efc6ac2a"

  on_macos do
    postflight_steps do
      run "xattr", args: ["-d", "com.apple.quarantine", "{{HOMEBREW_PREFIX}}/bin/rom2altsound"]
    end
  end

  url "https://github.com/Le-Syl21/rom2altsound/releases/download/v#{version}/rom2altsound-#{os}-#{arch}.tar.gz"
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
