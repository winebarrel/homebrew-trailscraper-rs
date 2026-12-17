class TrailscraperRs < Formula
  desc "Get valuable information out of AWS CloudTrail (Rust port of flosell/trailscraper)"
  homepage "https://github.com/winebarrel/trailscraper-rs"
  version "0.2.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/winebarrel/trailscraper-rs/releases/download/v0.2.0/trailscraper-rs-aarch64-apple-darwin.tar.xz"
    sha256 "f1a207450ddc7920e7d6381cd067a2de561d4de2611263e25c77e2ee752d9475"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/winebarrel/trailscraper-rs/releases/download/v0.2.0/trailscraper-rs-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d53d3af808d4da8024381daf342879a3b7ca0a98759b991d842f9b0d65aafc58"
    end
    if Hardware::CPU.intel?
      url "https://github.com/winebarrel/trailscraper-rs/releases/download/v0.2.0/trailscraper-rs-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "527c7eadfa2ac669d2d0d4ccc2ec43c5c03d049f37cbbacdf887d717b45015d3"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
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
      bin.install "trailscraper"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "trailscraper"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "trailscraper"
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
