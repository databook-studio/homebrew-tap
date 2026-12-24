class Saya < Formula
  desc "Database-aware terminal AI agent: TUI, schema discovery, read-only SQL"
  homepage "https://github.com/databook-studio/saya-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.11/saya-0.5.11-aarch64-apple-darwin.tar.gz"
      sha256 "f216b66094a7160d182c8fcbf637570f2e0275279904f9453546b2aa4f0ad3ee"
    end
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.11/saya-0.5.11-x86_64-apple-darwin.tar.gz"
      sha256 "d0f64a7817ac8a6aaa8a16bc20c65ae601cccdbf35a2ada847df4e4c3c9ce464"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.11/saya-0.5.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a355ec46ff7c6bc4fcd3891774c3aff7031a7a9e112584a93e43fdb45ad49a89"
    end
  end

  def install
    bin.install "saya"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/saya --version")
  end
end
