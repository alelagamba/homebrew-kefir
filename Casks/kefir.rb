cask "kefir" do
  version "2026.12.18.7"
  sha256 "10b319a387eef6ab8529a03e4589058bfb372c160bb258b12a844185ad30db81"

  url "https://github.com/alelagamba/kefir-releases/releases/download/v#{version}/Kefir-mac-arm64.dmg"
  name "Kefir"
  desc "Records and transcribes meetings on the Mac, notes written with Claude"
  homepage "https://github.com/alelagamba/kefir-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Kefir.app"

  # Kefir is signed with its own certificate, not notarized by Apple: as its install script does, the app leaves
  # quarantine, so macOS opens it without "Open Anyway"
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Kefir.app"]
  end

  uninstall quit: "io.github.alelagamba.kefir"

  zap trash: [
    "~/Library/Application Support/Kefir",
    "~/Library/Preferences/io.github.alelagamba.kefir.plist",
  ]
end
