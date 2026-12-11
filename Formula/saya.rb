class Saya < Formula
  desc "Database-aware terminal AI agent: TUI, schema discovery, read-only SQL"
  homepage "https://github.com/databook-studio/saya-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.8/saya-0.5.8-aarch64-apple-darwin.tar.gz"
      sha256 "072f44bac83fb9a52749fa1dc6386ace38077968627c1e25d6165f4faacd3f8d"
    end
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.8/saya-0.5.8-x86_64-apple-darwin.tar.gz"
      sha256 "379f53aefb7dddbd7adc028e7328fa9bac5be09104c36c3565e26af403372dcb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.8/saya-0.5.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5779094a748e2e8aead6dd2fdcfd9e17fc9616bdfa76d19e16af04947c145da6"
    end
  end

  def install
    bin.install "saya"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/saya --version")
  end
end
