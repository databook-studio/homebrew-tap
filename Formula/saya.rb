class Saya < Formula
  desc "Database-aware terminal AI agent: TUI, schema discovery, read-only SQL"
  homepage "https://github.com/databook-studio/saya-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.5/saya-0.5.5-aarch64-apple-darwin.tar.gz"
      sha256 "ac763bf3638982459e2ddd074458af2bbe67249033f7a7605e312817b1621fee"
    end
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.5/saya-0.5.5-x86_64-apple-darwin.tar.gz"
      sha256 "3c46ae3dc62d915debfea2df0fef74a0ec1125807ae9eef4e90cbc0f0947f64c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.5/saya-0.5.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a9307b6cd6103fcff99286b24acadbac567c6b2b550b6f53ddf55e09c75bc131"
    end
  end

  def install
    bin.install "saya"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/saya --version")
  end
end
