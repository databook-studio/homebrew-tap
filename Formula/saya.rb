class Saya < Formula
  desc "Database-aware terminal AI agent: TUI, schema discovery, read-only SQL"
  homepage "https://github.com/databook-studio/saya-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.4/saya-0.5.4-aarch64-apple-darwin.tar.gz"
      sha256 "afcf7c0b83c203e8a3523aa20eec520ceb97d6bc4a34693152e733d779b55fd8"
    end
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.4/saya-0.5.4-x86_64-apple-darwin.tar.gz"
      sha256 "cc11d4b94a443d02f8e74b56ba05fa2c261faccb4a5dc6f8307a142d4beb2f2c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.4/saya-0.5.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "064dee4d3d88031bb8582c94fb0131a4c41c284ec1d7a3f20b829539f589dcb6"
    end
  end

  def install
    bin.install "saya"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/saya --version")
  end
end
