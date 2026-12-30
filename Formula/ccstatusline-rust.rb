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
      url "https://github.com/dominion525/ccstatusline-rust/releases/download/v1.0.0/ccstatusline-rust-aarch64-apple-darwin.tar.xz"
      sha256 "1fc2a39da638fb6296ec82c87dddc60544cf396dac412df323455f607f40e188"
    end
    on_intel do
      url "https://github.com/dominion525/ccstatusline-rust/releases/download/v1.0.0/ccstatusline-rust-x86_64-apple-darwin.tar.xz"
      sha256 "a0957a3263c84989b689b1470eddbcbc1b0b0ad5e0f75a7db5a53bf9caebff17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dominion525/ccstatusline-rust/releases/download/v1.0.0/ccstatusline-rust-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6ff50ad572faf536ba4be18f8b1242aaeb2209ef64e5af720d31772d2eff878b"
    end
    on_intel do
      url "https://github.com/dominion525/ccstatusline-rust/releases/download/v1.0.0/ccstatusline-rust-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "297c457578b10b1abfb829067ba2499df7efd00443f000710f3cd368d9f83740"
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
