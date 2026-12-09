class Teer < Formula
  desc "teer: the essence of every revision. Semantic code review in Neovim."
  homepage "https://github.com/julianiff/teer"
  version "0.8.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/julianiff/teer/releases/download/v0.8.0/teer-aarch64-apple-darwin.tar.xz"
      sha256 "2cdcf3fd236c37eced3876ef05544b528a6ac3c6f38acebc1faeb89b0a3323d8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/julianiff/teer/releases/download/v0.8.0/teer-x86_64-apple-darwin.tar.xz"
      sha256 "27d155fd2fde84fdb856b6db2081e6eb143ca6afe171a5e1b4bc9d76f89251e3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/julianiff/teer/releases/download/v0.8.0/teer-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7aacf6b0a3308ace9231b444d8e6cfc8bcc1dbe0a1136d117b272534e9ff9288"
    end
    if Hardware::CPU.intel?
      url "https://github.com/julianiff/teer/releases/download/v0.8.0/teer-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fbf66aef69074b188726c463a2f5aa687cd163ccdf547f93b30dc1353345b3c8"
    end
  end
  license "Apache-2.0"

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
      bin.install "teer"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "teer"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "teer"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "teer"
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
