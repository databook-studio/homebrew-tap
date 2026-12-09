class Saya < Formula
  desc "Database-aware terminal AI agent: TUI, schema discovery, read-only SQL"
  homepage "https://github.com/databook-studio/saya-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.6/saya-0.5.6-aarch64-apple-darwin.tar.gz"
      sha256 "c476704ee88c6bcb6f9a00a196aeb35a3e83dae1829e07553bba9b836f7e7c78"
    end
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.6/saya-0.5.6-x86_64-apple-darwin.tar.gz"
      sha256 "f3ffb6c210eb092621b013260a48ed7e5713ae5a5a2457ae61137656d7f2f3a8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.6/saya-0.5.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5458e51faaf7629843c951ebb32ba78f1ceaf2bdf16e39e4a5c59f158ec35e23"
    end
  end

  def install
    bin.install "saya"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/saya --version")
  end
end
