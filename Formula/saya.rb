class Saya < Formula
  desc "Database-aware terminal AI agent: TUI, schema discovery, read-only SQL"
  homepage "https://github.com/databook-studio/saya-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.4.1/saya-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "712d71f32be16b6a039bb7ffd1db01eccbabf9ae2ed34b1af5af8e6a87f3ea47"
    end
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.4.1/saya-0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "34fb6b3e5feee2d158449f0dce621565b43aad0b7a2a02ddfb6dd14961f4d9bf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.4.1/saya-0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a91f0429ff952d791f6f1315d7c177e6d4bd0f2d9b57220fd2a3ebc29ba28814"
    end
  end

  def install
    bin.install "saya"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/saya --version")
  end
end
