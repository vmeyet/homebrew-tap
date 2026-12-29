class Revu < Formula
  desc "Review GitLab merge requests and GitHub pull requests from your terminal: a TUI plus scriptable commands."
  homepage "https://vmeyet.github.io/projects/revu-tui/"
  version "0.23.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vmeyet/revu-tui/releases/download/v0.23.0/revu-aarch64-apple-darwin.tar.xz"
      sha256 "3a6aaa0ab1bdbbc19dabe2193e567f9daabd1ee13c110479b1b19dcb85e79573"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vmeyet/revu-tui/releases/download/v0.23.0/revu-x86_64-apple-darwin.tar.xz"
      sha256 "d3d630bd05cfca990b1b7afd7ded1252d7aba053ee647e991fe60c2fcfbca1e4"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vmeyet/revu-tui/releases/download/v0.23.0/revu-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f7678ceae64f97e755c214f91be7467e465e5ee7f078b9a809b59175ac54c225"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vmeyet/revu-tui/releases/download/v0.23.0/revu-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d9f7fe6f1c445e91a6f0659a65a500323bb756824c7adfda5dd74ed7ae9b0461"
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
