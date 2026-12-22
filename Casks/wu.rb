cask "wu" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.8.1"
  sha256 arm:   "76826bba7d6d2c03a200c84249911b9a614e76e2467993510838a6d9e7e6694f",
         intel: "2053fede19655a5d75215077bd45cc370f7911242cc4b0c45dbcd261589555a9"

  url "https://github.com/dstrml/wu/releases/download/v#{version}/Wu-#{arch}.dmg"
  name "Wu"
  desc "Fast, lightweight code editor with built-in coding agents"
  homepage "https://wu.dstrml.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :catalina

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
