cask "wu" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.8.0"
  sha256 arm:   "47293baee5b8b83e806821cab7b562103c761d30d83826461ae5fd9f3c08b392",
         intel: "9082fb5003d47170795e39fc09236531fdb4abd89268e2addcbc8e2b242a8b60"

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
