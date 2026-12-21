cask "vpinball" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"
  ext = on_system_conditional macos: "dmg", linux: "tar.gz"

  version "10.9.0-7447-53174468b"
  sha256 arm:          "7d0da50cd45c8f5a8a5ccb9b8d11f1a36961fcec3f72197e9534e48912be2ba6",
         intel:        "eea47633e4704235f8792d0d364ca48745661e392b79183241e8de856d9d86ac",
         x86_64_linux: "f26839f42a1c13efe6aeb042af88de9c0173a75529ccaa7129d40c91cf4d62a5"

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
