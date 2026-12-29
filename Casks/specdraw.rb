cask "specdraw" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.14.0"
  sha256 arm:   "dabc03633cee50b94826b6c0f78c622e988584e42310a3cb8e0ebad73c38bda0",
         intel: "a62483d4bab9d2005cf718260e03383803dd5f3e2f0a8425cdd8f4564a80ba1b"

  url "https://dl.specdraw.dev/releases/v0.14.0/SpecDraw-#{arch}-apple-darwin.dmg"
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
