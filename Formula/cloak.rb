class Cloak < Formula
  desc "Command line tool for Cloak. Secret Management at Scale"
  homepage "https://cloakapp.dev"
  version "0.3.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Downstream-Key/cloak-cli/releases/download/v0.3.2/cloak-cli-aarch64-apple-darwin.tar.xz"
      sha256 "2c58b8d3f567bf084a077cb0d4a7fd9b3ddfca4229036d3d8600c436e614889a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Downstream-Key/cloak-cli/releases/download/v0.3.2/cloak-cli-x86_64-apple-darwin.tar.xz"
      sha256 "a6a9546eab475e7006c74a5c0d6cbf444c52603e7c773210a80b7473548a9c98"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Downstream-Key/cloak-cli/releases/download/v0.3.2/cloak-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "56a7770093430c61f2ebbda4b0ce0e588ba9d4bae5b7f0054754f3a43ab88ac8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Downstream-Key/cloak-cli/releases/download/v0.3.2/cloak-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ddd5dc8c63940c307b98d24817132b67ffe64183f9f5b2ebab8c08b001f637f3"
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
