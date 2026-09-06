class Saya < Formula
  desc "Database-aware terminal AI agent: TUI, schema discovery, read-only SQL"
  homepage "https://github.com/databook-studio/saya-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.4.0/saya-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "325431f1699e0364810c9a68e21938258fedb95eeae444bb76de8c3bd75b574d"
    end
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.4.0/saya-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "ba5803e42a951c1e0890304046bfb518eea0c4d33fb148476ce4df9f6e5d8806"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.4.0/saya-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "870fe88e4abb409f9aff3e6f66fd4f7cf3abf012322bcb0cf79ae1ff16cfc096"
    end
  end

  def install
    bin.install "saya"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/saya --version")
  end
end
