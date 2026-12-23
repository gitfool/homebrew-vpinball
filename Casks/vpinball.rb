cask "vpinball" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"
  ext = on_system_conditional macos: "dmg", linux: "tar.gz"

  version "10.9.0-7468-24fe1d6c7"
  sha256 arm:          "f7ffe87cf45bf319bfefeb49e38c469441722162f5d6b92971a508fbb9a328c7",
         intel:        "f95f52ebb84eb6c23f4a8e65a18a4ae76204a3c2bc68d8ffc4bb8c15725e49ff",
         x86_64_linux: "814c102a315a7cca076ff584caf4173081b6ccffdc91d6c4c0a1cb26092b64a0"

  on_macos do
    depends_on macos: :sonoma

    app "VPinballX_BGFX.app"
    binary "#{appdir}/VPinballX_BGFX.app/Contents/MacOS/VPinballX_BGFX"

    postflight_steps do
      run "xattr", args: ["-d", "com.apple.quarantine", "{{appdir}}/VPinballX_BGFX.app"]
    end
  end
  on_linux do
    depends_on arch: :x86_64

    binary "VPinballX_BGFX"
  end

  url "https://github.com/vpinball/vpinball/releases/download/v#{version}/VPinballX-#{version}-#{os}-#{arch}-Release.#{ext}"
  name "VPinballX"
  desc "Visual Pinball"
  homepage "https://github.com/vpinball/vpinball"

  livecheck do
    url :url
    regex(/^v?(\d+\.\d+\.\d+-\d+-[0-9a-f]+)$/)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  zap trash: [
    "~/.local/share/VPinballX",
    "~/.vpinball",
    "~/Library/Application Support/VPinballX",
  ]
end
