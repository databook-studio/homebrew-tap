class Saya < Formula
  desc "Database-aware terminal AI agent: TUI, schema discovery, read-only SQL"
  homepage "https://github.com/databook-studio/saya-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.9/saya-0.5.9-aarch64-apple-darwin.tar.gz"
      sha256 "1754b69b87e24eb93966537f1c007f32096bae23d4460f429764daa663e18f21"
    end
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.9/saya-0.5.9-x86_64-apple-darwin.tar.gz"
      sha256 "ec815e8fb47480055ce6926a82f6674e4ca78443646b76a173ddc8748603c686"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.9/saya-0.5.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8b0af0f954b4a3357b073f9484644ad981944cb051d1f55da0de0e0b3baf46fb"
    end
  end

  def install
    bin.install "saya"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/saya --version")
  end
end
