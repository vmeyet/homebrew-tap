class Revu < Formula
  desc "Review GitLab merge requests and GitHub pull requests from your terminal: a TUI plus scriptable commands."
  homepage "https://vmeyet.github.io/projects/revu-tui/"
  version "0.22.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vmeyet/revu-tui/releases/download/v0.22.1/revu-aarch64-apple-darwin.tar.xz"
      sha256 "ebf6a71cc116f9b03172c74b28de9322b65320cf881b0e60a873f09f3f10ca3d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vmeyet/revu-tui/releases/download/v0.22.1/revu-x86_64-apple-darwin.tar.xz"
      sha256 "4ffe58315667769f598660e74aa88a20553a28bc93786a94040fdbfa09a72a66"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vmeyet/revu-tui/releases/download/v0.22.1/revu-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "36001831d97661b3d6f60271dfbd8fe6b84d3fea55fcedffe3dad39d61720705"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vmeyet/revu-tui/releases/download/v0.22.1/revu-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ffe27f4d6fa64d46fe149794528a9e68f3f13b767f0b099997a0a6c7feb2d923"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "revu"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "revu"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "revu"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "revu"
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
