class Saya < Formula
  desc "Database-aware terminal AI agent: TUI, schema discovery, read-only SQL"
  homepage "https://github.com/databook-studio/saya-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.12/saya-0.5.12-aarch64-apple-darwin.tar.gz"
      sha256 "b656b09b1fe9a143ae929e1f8ffd97dac52be656ab3c6b06f58f8f5daeff81d7"
    end
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.12/saya-0.5.12-x86_64-apple-darwin.tar.gz"
      sha256 "d7cf0e053d5ba7ace0107863086b5e45211a8479e09dad9ded221a4ad0f2e2a5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.12/saya-0.5.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "56f5e406af1c24928a267b03828c95c64afd87ef7429bc8e2ef22d3dbb472170"
    end
  end

  def install
    bin.install "saya"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/saya --version")
  end
end
