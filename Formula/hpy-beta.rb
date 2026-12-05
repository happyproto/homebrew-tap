class HpyBeta < Formula
  desc "The HappyProto command line"
  homepage "https://happyproto.at"
  version "1.0.0-beta.8"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/happyproto/cli/releases/download/v1.0.0-beta.8/hpy-cli-aarch64-apple-darwin.tar.xz"
      sha256 "d25795efc4a591aafb8f6343e5ec3ef05fffbb2ac7e9da512473d5dbe6cf8641"
    end
    if Hardware::CPU.intel?
      url "https://github.com/happyproto/cli/releases/download/v1.0.0-beta.8/hpy-cli-x86_64-apple-darwin.tar.xz"
      sha256 "10a76932fd5ea65b2eab9e64305b917a026518089ea5b43470710db6327e8595"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/happyproto/cli/releases/download/v1.0.0-beta.8/hpy-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "86be4d7d9d49a5f7d9a1bc5cdf0393967a1c0bccfc7ce875824f01b066b78d6f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/happyproto/cli/releases/download/v1.0.0-beta.8/hpy-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "017b2293c715181497395494167b6d34dad5da4daba4d42413c41aacb6661df4"
    end
  end
  license "MIT"
  conflicts_with "hpy", "hpy-alpha", because: "each release channel installs the same hpy"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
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
      bin.install "hpy"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "hpy"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "hpy"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "hpy"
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
