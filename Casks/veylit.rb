cask "veylit" do
  version "2.2.0"
  sha256 "a70fbf6fdb1c8375b74984c0c161b49c25a6932343f604fe42a2c1e385188c6f"

  url "https://github.com/code-savan/veylit/releases/download/v#{version}/Veylit.dmg"
  name "Veylit"
  desc "Dynamic Island for the Mac: music, focus, files and sending to Windows PCs"
  homepage "https://github.com/code-savan/veylit"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Veylit.app"

  # Veylit is self-signed rather than notarised through Apple's paid programme.
  # Clear the download quarantine flag so it opens without the Gatekeeper prompt.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Veylit.app"]
  end

  uninstall quit: "app.veylit.mac"

  zap trash: [
    "~/Library/Application Support/Veylit",
    "~/Library/Preferences/app.veylit.mac.plist",
  ]

  caveats <<~EOS
    Veylit is open source and self-signed, not notarised through Apple's paid developer programme.
    This cask removes macOS's download quarantine flag from Veylit.app so it opens directly.
    Source and build steps: https://github.com/code-savan/veylit
    Veylit updates itself; `brew upgrade` isn't needed.
  EOS
end
