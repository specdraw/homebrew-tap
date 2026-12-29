cask "specdraw" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.0.0"
  sha256 arm:   "4bbb9bfd347429582bf47a278e433e22e24e22619a53f85e7747abb0c55a3fa5",
         intel: "b20c4be9a0ff6b977e9a0deae2e6b8e0f3e257483ecdaaace9870873c0096dcc"

  url "https://dl.specdraw.dev/releases/v1.0.0/SpecDraw-#{arch}-apple-darwin.dmg"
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
