cask "vpinball" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"
  ext = on_system_conditional macos: "dmg", linux: "tar.gz"

  version "10.9.0-7267-6a54969e2"
  sha256 arm:          "29f64678cfa13486e95b033a50ac2b27ad021c0c9c9cb1254236479bfe8e0138",
         intel:        "6ea5f472f4b9e19869541c612d29e8e98b4a9221c2c1a9583a75334d30dbdc73",
         x86_64_linux: "57050bc7e242908df530b9e4dd6f6f48730f2490226e75c2b1e3ee9aa25d9ceb"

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

  url "https://github.com/vpinball/vpinball/releases/download/v#{version}/VPinballX_BGFX-#{version}-#{os}-#{arch}-Release.#{ext}"
  name "VPinballX BGFX"
  desc "Visual Pinball BGFX"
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
