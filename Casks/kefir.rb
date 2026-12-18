cask "kefir" do
  version "2026.12.18.2"
  sha256 "ca64655f1b8b90b9203a55555864af786ae9561324a7445c5aef5b455d4c8598"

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
