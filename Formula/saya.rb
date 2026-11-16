class Saya < Formula
  desc "Database-aware terminal AI agent: TUI, schema discovery, read-only SQL"
  homepage "https://github.com/databook-studio/saya-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.0/saya-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "b8ba56c0b2a2b6907743481021da90733d4c270d10584bf7c4634f6316958065"
    end
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.0/saya-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "6bb3458537fe7abae0f743d1f8d50a0080d14603442f269665ad0ec206360ca1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.0/saya-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b6e5b33f3b83ee1b157e5aafa3830c5f6b279b3575f41d2967478fcd537db905"
    end
  end

  def install
    bin.install "saya"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/saya --version")
  end
end
