cask "rom2altsound" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "0.10.1"
  sha256 arm:          "d143f1e9bfe5212627b32ecd74be7f565b6923613c856484665b5d4f36f8928a",
         intel:        "54d5c6571bf5e6559084882faab3b63d2238a7bda2ec3f7fc6bbfa6481a1247e",
         arm64_linux:  "78f3f1c6372bba6bc3c1c9e48b98eebf9ed7867fa1b98d46672257508a256cae",
         x86_64_linux: "249357bebf927da142bb48edf861ea238b581e3f66a9bf7506960bc8f51addf0"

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
