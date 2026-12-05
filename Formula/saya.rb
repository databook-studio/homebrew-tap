class Saya < Formula
  desc "Database-aware terminal AI agent: TUI, schema discovery, read-only SQL"
  homepage "https://github.com/databook-studio/saya-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.3/saya-0.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "00a2197e2e855243629f7e6331a98725e104f51c678361bf1eea369a2cee1679"
    end
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.3/saya-0.5.3-x86_64-apple-darwin.tar.gz"
      sha256 "d6ea15fc0771c4636296327bf554b31a1f4673b0c6e43b40da4eb1919bea9ba7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.3/saya-0.5.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "871c5d58d8c3ef77d2c8b5849a9d5999e70178a76c9820ce8b0143f8a040351f"
    end
  end

  def install
    bin.install "saya"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/saya --version")
  end
end
