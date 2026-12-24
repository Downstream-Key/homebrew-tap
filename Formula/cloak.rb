class Cloak < Formula
  desc "Command line tool for Cloak. Secret Management at Scale"
  homepage "https://cloakapp.dev"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Downstream-Key/cloak-cli/releases/download/v0.3.1/cloak-cli-aarch64-apple-darwin.tar.xz"
      sha256 "17099beab77cfc872fc1a9377979288dde18af3753d1a308e3cb31d1fd1149af"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Downstream-Key/cloak-cli/releases/download/v0.3.1/cloak-cli-x86_64-apple-darwin.tar.xz"
      sha256 "0a02d2086f8fd643d6e2f814151631e8f71608d43c1b9c97f604f08511c89efa"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Downstream-Key/cloak-cli/releases/download/v0.3.1/cloak-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "fec7260d32294a09ae917b8dd9810bd6c61bf59bbedfdd4edbb911c1c0b320b3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Downstream-Key/cloak-cli/releases/download/v0.3.1/cloak-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "de19fc4cd366925d0d3ead532fca76fdf293a192655c792079b68c1a8fdc8ee6"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {}
  }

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
      bin.install "cloak"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "cloak"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "cloak"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "cloak"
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
