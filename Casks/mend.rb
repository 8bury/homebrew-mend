cask "mend" do
  version "0.2.1"
  sha256 "ef17061c885abcc3afcef6b721a9d8f1ccc839cabb40a1e5787a559fa3104959"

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
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Mend.app"],
        must_succeed: false
  end

  zap trash: "~/Library/Application Support/mend"
end
