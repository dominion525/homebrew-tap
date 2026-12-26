class CcstatuslineRust < Formula
  desc "Rust port of ccstatusline, a status line formatter for Claude Code"
  homepage "https://github.com/dominion525/ccstatusline-rust"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dominion525/ccstatusline-rust/releases/download/v0.1.0/ccstatusline-rust-aarch64-apple-darwin.tar.xz"
      sha256 "c9f4ff7caf5b51d83906560cf0ff9fe8a9dbe3c5aeaa7474d4217140ee986f36"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dominion525/ccstatusline-rust/releases/download/v0.1.0/ccstatusline-rust-x86_64-apple-darwin.tar.xz"
      sha256 "c0759ef63a21cafcc34cd2d07953603c25df40143d4ff2be890b5cbf5ffcf0bc"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dominion525/ccstatusline-rust/releases/download/v0.1.0/ccstatusline-rust-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a7d763435247d65bd45f4ec9a14a45f1a44bc99b0398aaa7f119c1e5260edb43"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dominion525/ccstatusline-rust/releases/download/v0.1.0/ccstatusline-rust-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e9a0c5332d564a032d1059272dce0bb6a06178af428215ba450115153519daea"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "ccstatusline-rust", "ccstatusline-rust-config"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "ccstatusline-rust", "ccstatusline-rust-config"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "ccstatusline-rust", "ccstatusline-rust-config"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "ccstatusline-rust", "ccstatusline-rust-config"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
