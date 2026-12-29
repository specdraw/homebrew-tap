class Specdraw < Formula
  desc "AI-native declarative engineering diagram engine (Pure-Rust CLI & stdio MCP server)"
  homepage "https://specdraw.dev"
  version "0.13.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.specdraw.dev/releases/v0.13.1/specdraw-cli-aarch64-apple-darwin.tar.gz"
      sha256 "08ce35b7a434a34f2b018ac96da4ebb1fa31639fbe2f471fa0055c66e5904cf8"
    end
    on_intel do
      url "https://dl.specdraw.dev/releases/v0.13.1/specdraw-cli-x86_64-apple-darwin.tar.gz"
      sha256 "696828b752aee5877eb983784eac9b79395a167e2664efbb5114eb32d35dd622"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.specdraw.dev/releases/v0.13.1/specdraw-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7575deac2c261a6b2932b7f2858c575189feeafab5f89421b2fe2b68aae839b8"
    end
    on_intel do
      url "https://dl.specdraw.dev/releases/v0.13.1/specdraw-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e62ebbc6d47266a02f63f8f8cc97d2e69b876d653bae09741d4f83e9713ce61b"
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
