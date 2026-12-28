class CcstatuslineRust < Formula
  desc "Customizable status line for Claude Code, a fast Rust port of ccstatusline"
  homepage "https://github.com/dominion525/ccstatusline-rust"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/dominion525/ccstatusline-rust/releases/download/v0.1.0/ccstatusline-rust-aarch64-apple-darwin.tar.xz"
      sha256 "c9f4ff7caf5b51d83906560cf0ff9fe8a9dbe3c5aeaa7474d4217140ee986f36"
    end
    on_intel do
      url "https://github.com/dominion525/ccstatusline-rust/releases/download/v0.1.0/ccstatusline-rust-x86_64-apple-darwin.tar.xz"
      sha256 "c0759ef63a21cafcc34cd2d07953603c25df40143d4ff2be890b5cbf5ffcf0bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dominion525/ccstatusline-rust/releases/download/v0.1.0/ccstatusline-rust-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a7d763435247d65bd45f4ec9a14a45f1a44bc99b0398aaa7f119c1e5260edb43"
    end
    on_intel do
      url "https://github.com/dominion525/ccstatusline-rust/releases/download/v0.1.0/ccstatusline-rust-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e9a0c5332d564a032d1059272dce0bb6a06178af428215ba450115153519daea"
    end
  end

  def install
    bin.install "ccstatusline-rust", "ccstatusline-rust-config"
    doc.install "THIRD-PARTY-LICENSES.txt"
  end

  test do
    input = '{"model":{"id":"claude-opus-4-6","display_name":"Opus"}}'
    assert_match "Opus", pipe_output(bin/"ccstatusline-rust", input, 0)
  end
end
