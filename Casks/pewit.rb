cask "pewit" do
  version "1.0.0-beta.20"
  sha256 "61ac0bd828af793e8e6a65a236d3717964b3e749dd126ee50983ab8b6df50d23"

  url "https://github.com/irfanfaiz25/pewit/releases/download/v#{version}/Pewit_#{version}_aarch64.dmg"
  name "Pewit"
  desc "Quiet companion in the notch: todos, notes, docs, reminders and a screen reader"
  homepage "https://github.com/irfanfaiz25/pewit"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Pewit.app"

  # Pewit is not signed with an Apple Developer ID yet (D-050): without this macOS blocks the first
  # launch. The checksum above is what proves the download is the release.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Pewit.app"]
  end

  # "brew uninstall --zap" also removes the data and the caches (not your docs folder).
  zap trash: [
    "~/Library/Application Support/app.pewit.desktop",
    "~/Library/Caches/app.pewit.desktop",
    "~/Library/Preferences/app.pewit.desktop.plist",
    "~/Library/WebKit/app.pewit.desktop",
  ]
end
