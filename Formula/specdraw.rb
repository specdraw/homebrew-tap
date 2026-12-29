class Specdraw < Formula
  desc "AI-native declarative engineering diagram engine (Pure-Rust CLI & stdio MCP server)"
  homepage "https://specdraw.dev"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.specdraw.dev/releases/v0.14.0/specdraw-cli-aarch64-apple-darwin.tar.gz"
      sha256 "f57bf6a5bca46996694f9369dd124e23a6cc06089e3ea1fdb14226b9bccc6dab"
    end
    on_intel do
      url "https://dl.specdraw.dev/releases/v0.14.0/specdraw-cli-x86_64-apple-darwin.tar.gz"
      sha256 "39273b7be9092621306286e5c2ea706b6ab6623e7d86e8ffeedde9c1cec36f4c"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.specdraw.dev/releases/v0.14.0/specdraw-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a99401840936f6cb47de680b7967c645b78ae3e0fec663d99de540acca1e0879"
    end
    on_intel do
      url "https://dl.specdraw.dev/releases/v0.14.0/specdraw-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "33fdf0c4b81bd598622d794665fdffa62db322ae1558ad3001b463a049f7825e"
    end
  end

  def install
    bin.install "specdraw"
    doc.install "README.md", "LICENSE", "THIRD_PARTY_NOTICES.md"
    generate_completions_from_executable(bin/"specdraw", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/specdraw --version")
    system bin/"specdraw", "init", "--kind", "flowchart", "--out", testpath/"smoke.specdraw.yaml"
    system bin/"specdraw", "validate", testpath/"smoke.specdraw.yaml", "--strict"
  end
end
