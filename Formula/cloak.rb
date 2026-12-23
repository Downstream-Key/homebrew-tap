class Cloak < Formula
  desc "Command line tool for Cloak. Secret Management at Scale"
  homepage "https://cloakapp.dev"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Downstream-Key/cloak-cli/releases/download/v0.1.1/cloak-cli-aarch64-apple-darwin.tar.xz"
      sha256 "d0e4e5424875052252b0d9f857829c80dcdd8cab7747ecbc7efcac0c48315894"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Downstream-Key/cloak-cli/releases/download/v0.1.1/cloak-cli-x86_64-apple-darwin.tar.xz"
      sha256 "09e780e2eff6a75ea34c9350f1112c3191fddc30d8616a918017174ce96f500c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Downstream-Key/cloak-cli/releases/download/v0.1.1/cloak-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d695cce9b174aec19af9c7fdfdf8301ee4e75d0f8eae09592dc3e5b99563fb25"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Downstream-Key/cloak-cli/releases/download/v0.1.1/cloak-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b78603801371a1fdfe57d0e9ffe39268a944b044dd7ea1d4aaccfaba4dbac9a8"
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
