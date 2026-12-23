class Saya < Formula
  desc "Database-aware terminal AI agent: TUI, schema discovery, read-only SQL"
  homepage "https://github.com/databook-studio/saya-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.10/saya-0.5.10-aarch64-apple-darwin.tar.gz"
      sha256 "03c10d77adb56c12501ac7555e799a460906549ab5de25f0779b6d0e9d54e677"
    end
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.10/saya-0.5.10-x86_64-apple-darwin.tar.gz"
      sha256 "211c2083af6471ae1f3ce701468ba12258fea9c5f35c63bd3ef9cd1dfcbee942"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.10/saya-0.5.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ebb6ce8edfd8ae027480a08c2f0447841f67ea3ef38a1e254230e9c5aeeeea36"
    end
  end

  def install
    bin.install "saya"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/saya --version")
  end
end
