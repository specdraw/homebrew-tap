class Specdraw < Formula
  desc "AI-native declarative engineering diagram engine (Pure-Rust CLI & stdio MCP server)"
  homepage "https://specdraw.dev"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.specdraw.dev/releases/v1.2.0/specdraw-cli-aarch64-apple-darwin.tar.gz"
      sha256 "2e98c52751fec0dd1b32b3b47cd37daac0bdb63567b6332fba257fc4255ea980"
    end
    on_intel do
      url "https://dl.specdraw.dev/releases/v1.2.0/specdraw-cli-x86_64-apple-darwin.tar.gz"
      sha256 "455603928d0699405a0381cdb7bfae8d5e8e4853ce9e40520b8ecf2b9fe1c9cb"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.specdraw.dev/releases/v1.2.0/specdraw-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b16b3d219837efc2060151c154434f5eee5d28daf1654bead9ff021a6ba938ee"
    end
    on_intel do
      url "https://dl.specdraw.dev/releases/v1.2.0/specdraw-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e34ae4ffc5c359bc2824acd466b1eb3b086cae62c014bee075f13f44bf96fb81"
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
