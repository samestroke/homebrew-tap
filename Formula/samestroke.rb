class Samestroke < Formula
  desc "Generates PlantUML class diagrams from source code, and pushes the diagrams of a repository to Samestroke"
  homepage "https://samestroke.com"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/samestroke/cli/releases/download/v0.7.0/samestroke-cli-aarch64-apple-darwin.tar.xz"
      sha256 "eb3ca136ab97280411bf1b83a0e28536dab26b6d8129f21ed3c3a20ea4c177bc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/samestroke/cli/releases/download/v0.7.0/samestroke-cli-x86_64-apple-darwin.tar.xz"
      sha256 "d4373e5713db1e6ad3db51f00e5d0637937bc3a93f07f7b7bafb2f00d8ef548b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/samestroke/cli/releases/download/v0.7.0/samestroke-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "73f5ba92e0bba88f97184eb98b20eabfec36874be91b381a495bfd773521f27c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/samestroke/cli/releases/download/v0.7.0/samestroke-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c89a40e38bc849372703426215a4ec55c62ea2b4e59f1177c75fa9d30f7e8791"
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
