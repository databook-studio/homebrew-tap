class Saya < Formula
  desc "Database-aware terminal AI agent: TUI, schema discovery, read-only SQL"
  homepage "https://github.com/databook-studio/saya-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.7/saya-0.5.7-aarch64-apple-darwin.tar.gz"
      sha256 "4a4938598792322c07bc29decb661531954b5e9083ded4b25f7f5cc778907346"
    end
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.7/saya-0.5.7-x86_64-apple-darwin.tar.gz"
      sha256 "d8be42b581aa9d4722b7f35028245717693983f831ce3b411199122b9bf90971"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.7/saya-0.5.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d3f2ed37348bb8110a43289d207103dd8d89959d33e5d883931b0b25caba09d7"
    end
  end

  def install
    bin.install "saya"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/saya --version")
  end
end
