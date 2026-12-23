class Cloak < Formula
  desc "Command line tool for Cloak, the secrets manager for teams"
  homepage "https://cloakapp.dev"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Downstream-Key/cloak-cli/releases/download/v0.1.0/cloak-cli-aarch64-apple-darwin.tar.xz"
      sha256 "2af176747611a3a026f172306645f69239114337e2927a760484e1745c3485d1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Downstream-Key/cloak-cli/releases/download/v0.1.0/cloak-cli-x86_64-apple-darwin.tar.xz"
      sha256 "d96716a879089e96a66be0f2c479522697af489efacdc76275f6a702a46c429e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Downstream-Key/cloak-cli/releases/download/v0.1.0/cloak-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "dbf400bcaae8211b0a2a89d403a3d97a1afdb25c6376be4f6697e9917036de62"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Downstream-Key/cloak-cli/releases/download/v0.1.0/cloak-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a72a6c2ce03bee3d0cf741dfd8542bf10fe78aca0c58aa1680af9c03c36f2dbb"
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
