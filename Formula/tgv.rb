class Tgv < Formula
  desc "Explore genomes in the terminal. Light, blazing fast 🚀, vim-motion."
  homepage "https://github.com/zeqianli/tgv"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/zeqianli/tgv/releases/download/v0.6.0/tgv-aarch64-apple-darwin.tar.xz"
      sha256 "f4dba4731d7c40e3dd0725aa87a10d8fdf0e52ae59c508f6f82de0af2c2da9f3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/zeqianli/tgv/releases/download/v0.6.0/tgv-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ee116adbc6265e115c6708dde3ddd373b51059c444443a53b39d82e1c153110c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zeqianli/tgv/releases/download/v0.6.0/tgv-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e30763941288828340682cc09199896cde01d836e48c132a8b1296a74fc62659"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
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
      bin.install "tgv", "tgv-gui"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "tgv", "tgv-gui"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "tgv", "tgv-gui"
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
