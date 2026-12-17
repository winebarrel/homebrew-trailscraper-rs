class TrailscraperRs < Formula
  desc "Get valuable information out of AWS CloudTrail (Rust port of flosell/trailscraper)"
  homepage "https://github.com/winebarrel/trailscraper-rs"
  version "0.1.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/winebarrel/trailscraper-rs/releases/download/v0.1.0/trailscraper-rs-aarch64-apple-darwin.tar.xz"
    sha256 "b82e5080fa99f2bd47228eadd2265e0286c75d73d665067eceb247024846fa3c"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/winebarrel/trailscraper-rs/releases/download/v0.1.0/trailscraper-rs-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "aaf5e8530de67193ee611d88fd7b90174482f4cf47d706337a63c017d29326c3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/winebarrel/trailscraper-rs/releases/download/v0.1.0/trailscraper-rs-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8c58f62334e1337725eb8b53d0d200afd269c36f0802e5222e2fb3912c75706c"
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
