cask "rom2altsound" do
  os macos: "macos", linux: "linux"
  ext = on_system_conditional macos: "tar.gz", linux: "tar.gz"

  version "0.9.0"
  sha256 arm:          "c5175b0fd6955497ba50261095f1c18151808d78a8c09902114fe0be8e972550",
         intel:        "e2f01755d3a7f8a587a2abdef91438ef5f74d277d231364081113c641c3c61dc",
         arm64_linux:  "1c0ccda521d42c737f25c6cb88dd2a1c3123f943736dd4611f9dfafeb6a58f73",
         x86_64_linux: "b4ca75e0a560c5bc040a5f686c82995427680c8506fbb3d245a89237a98dc2c5"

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
