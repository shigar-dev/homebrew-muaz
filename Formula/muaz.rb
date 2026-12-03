class Muaz < Formula
  desc "AI agent CLI with embedded API and UI"
  homepage "https://github.com/shigar-dev/releases-muaz"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/shigar-dev/releases-muaz/releases/download/v0.7.0/muaz-aarch64-apple-darwin.tar.xz"
      sha256 "8c3dfd7baac633ed52adc81508a27818dfd936edbff118b13851ce4612e0d226"
    end
    if Hardware::CPU.intel?
      url "https://github.com/shigar-dev/releases-muaz/releases/download/v0.7.0/muaz-x86_64-apple-darwin.tar.xz"
      sha256 "a38e9291585094dd7834d0b106473f37306be3ce90e57428ba71759dbd518d2f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/shigar-dev/releases-muaz/releases/download/v0.7.0/muaz-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "abf48c1ff51cbf734635029c5750e6bf4c808ea6e2262ced0171d8b93240c9b0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/shigar-dev/releases-muaz/releases/download/v0.7.0/muaz-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d247e1a223a5b211076173c76a8fd246915862374b7bfd30535135a6927f196f"
    end
  end

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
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
      bin.install "muaz"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "muaz"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "muaz"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "muaz"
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
