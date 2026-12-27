class Saya < Formula
  desc "Database-aware terminal AI agent: TUI, schema discovery, read-only SQL"
  homepage "https://github.com/databook-studio/saya-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.13/saya-0.5.13-aarch64-apple-darwin.tar.gz"
      sha256 "eb7a6ae9d15f7d418970abdfe2a0b6b84a5d967648c37c9a2ed366f337c78304"
    end
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.13/saya-0.5.13-x86_64-apple-darwin.tar.gz"
      sha256 "ccc859b9e8e358b116fc921b5069ce39a4afb3743278415297acc5a11d9c7cc2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.13/saya-0.5.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "76efaae94c7fbc1a60d78914c472dec0a23aaa6d478150ca8dd698048b5c6e9b"
    end
  end

  def install
    bin.install "saya"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/saya --version")
  end
end
