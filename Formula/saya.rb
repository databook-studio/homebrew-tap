class Saya < Formula
  desc "Database-aware terminal AI agent: TUI, schema discovery, read-only SQL"
  homepage "https://github.com/databook-studio/saya-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.1/saya-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "e34b8ebe21a5397c330a7fabf5122626fffedaf5fc5f286eb1699953fcc09581"
    end
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.1/saya-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "29cc262d43b75b20419a08a91d6fc45e94ca2a130564dfe7178acc09868e80c9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.1/saya-0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "43df432c15cb52fd83493d84f0220b065a8e56afc202676fef6daccf631412fa"
    end
  end

  def install
    bin.install "saya"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/saya --version")
  end
end
