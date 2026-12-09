cask "mend" do
  version "0.2.0"
  sha256 "4194f128d06296be79db0fecd2e3ab7bfc47d0c22705671efdeed074f39fc975"

  url "https://github.com/8bury/mend/releases/download/v#{version}/mend-#{version}-macos-arm64.dmg"
  name "Mend"
  desc "Local-only English spelling and grammar checker"
  homepage "https://github.com/8bury/mend"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Mend.app"
  binary "#{appdir}/Mend.app/Contents/MacOS/mend"

  # mend is ad-hoc signed and not notarized. without this, macOS may run it from a
  # translocated copy and the Accessibility permission never registers.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Mend.app"]
  end

  zap trash: "~/Library/Application Support/mend"
end
