cask "veylit" do
  version "2.3.0"
  sha256 "451128f9878807b35654037f71210f53bf574200373476bf3de35095cd034cbc"

  url "https://github.com/code-savan/veylit/releases/download/v#{version}/Veylit.dmg"
  name "Veylit"
  desc "Dynamic Island for music, focus, files and sending files to Windows PCs"
  homepage "https://github.com/code-savan/veylit"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Veylit.app"

  # Veylit is self-signed rather than notarised through Apple's paid programme.
  # Clear the download quarantine flag so it opens without the Gatekeeper prompt.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Veylit.app"]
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
