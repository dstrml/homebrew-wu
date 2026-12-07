cask "wu" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.7.0"
  sha256 arm:   "c690f35d8c9275ae7485f4e8a9ccc2003e7d6bd49c8a80543943b54120614c85",
         intel: "afb68f312b9d9684bace5b6f5f17ac81531a98a038b7486bc2dbb46adb5ec112"

  url "https://github.com/dstrml/wu/releases/download/v#{version}/Wu-#{arch}.dmg"
  name "Wu"
  desc "Fast, lightweight code editor with built-in coding agents"
  homepage "https://wu.dstrml.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Wu.app"
  binary "#{appdir}/Wu.app/Contents/MacOS/cli", target: "wu"

  # Wu is not notarized yet, so Gatekeeper would refuse to open a quarantined copy.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Wu.app"]
  end

  zap trash: [
    "~/.config/wu",
    "~/.local/state/Wu",
    "~/Library/Application Support/Wu",
    "~/Library/Caches/Wu",
    "~/Library/Logs/Wu",
    "~/Library/Preferences/me.farshed.Wu.plist",
    "~/Library/Saved Application State/me.farshed.Wu.savedState",
  ]
end
