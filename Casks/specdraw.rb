cask "specdraw" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.13.1"
  sha256 arm:   "9aaece8083af278594df689861c1ae7a9803e28498fc67caf2b44ef7874bd996",
         intel: "72b874e4bb520e691c524207a581ffc432bfebb2619db6b0aff2df46fd2f7604"

  url "https://dl.specdraw.dev/releases/v0.13.1/SpecDraw-#{arch}-apple-darwin.dmg"
  name "SpecDraw"
  desc "Native Dioxus 0.7 desktop studio for SpecDraw declarative engineering diagrams"
  homepage "https://specdraw.dev"

  livecheck do
    url "https://github.com/specdraw/specdraw/releases/latest"
    strategy :github_latest
  end

  app "SpecDraw.app"

  zap trash: [
    "~/Library/Application Support/SpecDraw",
    "~/Library/Preferences/dev.specdraw.app.plist",
    "~/Library/Saved Application State/dev.specdraw.app.savedState",
  ]
end
