class Samestroke < Formula
  desc "Generates PlantUML class diagrams from source code"
  homepage "https://samestroke.com"
  version "0.6.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/samestroke/cli/releases/download/v0.6.1/samestroke-cli-aarch64-apple-darwin.tar.xz"
      sha256 "393cb0905221f74cb4bbe6785582714f35d90c627d792aec187cda5884046b1d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/samestroke/cli/releases/download/v0.6.1/samestroke-cli-x86_64-apple-darwin.tar.xz"
      sha256 "95883461d0ab7ca8f6525d303d89054ef0a11ce45f2239357893edba510d2d07"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/samestroke/cli/releases/download/v0.6.1/samestroke-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3792aa4a923f9c1c76af75250734c41333e1900a5f94c5903c56c9f9584b738c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/samestroke/cli/releases/download/v0.6.1/samestroke-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f03e35689b4b62230ceb8d4155bdd40fc4c4be1eaa9acdec67feded6331be77c"
    end
  end
  license "MIT"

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
      bin.install "samestroke"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "samestroke"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "samestroke"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "samestroke"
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
