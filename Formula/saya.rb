class Saya < Formula
  desc "Database-aware terminal AI agent: TUI, schema discovery, read-only SQL"
  homepage "https://github.com/databook-studio/saya-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.14/saya-0.5.14-aarch64-apple-darwin.tar.gz"
      sha256 "920adfff04614004f20c3511034bfa18c7e551bab921123d59a73db4cc87c0c6"
    end
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.14/saya-0.5.14-x86_64-apple-darwin.tar.gz"
      sha256 "624c9964670c5af4eff38f8bdafc813f927156292f8be78169c0577b28ca7f58"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.14/saya-0.5.14-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8f3d8d9a7dff8fd25d97772fd6da790571fb976c0f0f8e43db1b3fb11ee5f009"
    end
  end

  def install
    bin.install "saya"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/saya --version")
  end
end
