cask "specdraw" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.2.0"
  sha256 arm:   "cef16c37448e3a3be954ede6be24d1c1cd6b66e52520f7e1f72cb1463dab68b8",
         intel: "2749906e981555e1779ace6bc83070b3f944ff1c6259551d43691a5b681e50d7"

  url "https://dl.specdraw.dev/releases/v1.2.0/SpecDraw-#{arch}-apple-darwin.dmg"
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
