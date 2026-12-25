cask "vpinball" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"
  ext = on_system_conditional macos: "dmg", linux: "tar.gz"

  version "10.9.0-7482-60138bc76"
  sha256 arm:          "4a97b250e8e8730ad659b66815388ee18f5d93f2166637376087258af583e293",
         intel:        "b44cfc4ade6ad7ec0e65a9d623322d2d81a3cfe81a47efede613b8b4176a2947",
         x86_64_linux: "110c78fa2637e11ebf6a506e462d61943e387a418823190b4e0b420e4ab9c851"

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
