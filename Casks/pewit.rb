cask "pewit" do
  version "1.0.0-beta.2"
  sha256 "9f57aa8cd8bef3db3a1976f7a03cb08d022cb7d231eb87f2f264fb77af2c0903"

  url "https://github.com/irfanfaiz25/pewit/releases/download/v#{version}/Pewit_#{version}_aarch64.dmg"
  name "Pewit"
  desc "Quiet companion in the notch: todos, notes, docs, reminders and a screen reader"
  homepage "https://github.com/irfanfaiz25/pewit"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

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
