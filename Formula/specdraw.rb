class Specdraw < Formula
  desc "AI-native declarative engineering diagram engine (Pure-Rust CLI & stdio MCP server)"
  homepage "https://specdraw.dev"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.specdraw.dev/releases/v1.0.0/specdraw-cli-aarch64-apple-darwin.tar.gz"
      sha256 "4f81f77b65775aa9bea96a6b6e7b3c036f0a6af93a90e25b25d8c6785d1de5e7"
    end
    on_intel do
      url "https://dl.specdraw.dev/releases/v1.0.0/specdraw-cli-x86_64-apple-darwin.tar.gz"
      sha256 "29c5d99ab0042000266141965992c66d846ac51dbf2bf31bac34e8699eab8a46"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.specdraw.dev/releases/v1.0.0/specdraw-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "70aaf439052a1686e1498f74b1d49db2a2d0ca3f19a1ce025d725d827454dada"
    end
    on_intel do
      url "https://dl.specdraw.dev/releases/v1.0.0/specdraw-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "25e2b3142b4c65f6d998cf18c92e66d855b45d2705bf8ad83481a79e2e0da94d"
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
