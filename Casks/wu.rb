cask "wu" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.9.0"
  sha256 arm:   "bbee33ab0f74d257302298baeb8f9f01a8f3f4e9861023c451aa51db23778510",
         intel: "6455991043b12ff0744f851cc1198cb9694e9b5b21e5db073aa349d632c9683c"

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
