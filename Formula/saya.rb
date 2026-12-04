class Saya < Formula
  desc "Database-aware terminal AI agent: TUI, schema discovery, read-only SQL"
  homepage "https://github.com/databook-studio/saya-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.2/saya-0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "5afc35ffeee9295e1a390a7d89c8c8295abac83c7857875dfc3bc2db55dd019e"
    end
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.2/saya-0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "76f7b67c05a943399cfa0029474c56bf7c94046df30ef067c55b6a0626dd17f7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/databook-studio/saya-cli/releases/download/v0.5.2/saya-0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2d97124ea264f4524cd713b7db914d6896d75049f86197495c9151cb8c46c0d5"
    end
  end

  def install
    bin.install "saya"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/saya --version")
  end
end
