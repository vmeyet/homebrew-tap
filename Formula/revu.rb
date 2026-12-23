class Revu < Formula
  desc "Review GitLab merge requests and GitHub pull requests from your terminal: a TUI plus scriptable commands."
  homepage "https://vmeyet.github.io/projects/revu-tui/"
  version "0.22.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vmeyet/revu-tui/releases/download/v0.22.0/revu-aarch64-apple-darwin.tar.xz"
      sha256 "e2a0b8a1da7a41aa2ff4733393a3ac05f5c60382621b5d26f9a3fa2bc5bea923"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vmeyet/revu-tui/releases/download/v0.22.0/revu-x86_64-apple-darwin.tar.xz"
      sha256 "645c892b04fbab9dd6ee21407c5af454de71a0d1e7bdb11fe794f9bf63e3c8f6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vmeyet/revu-tui/releases/download/v0.22.0/revu-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "322b7a2e0881a48ffafbf32e7155f69ce87c82e3cb2adfb8875e9de48224736b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vmeyet/revu-tui/releases/download/v0.22.0/revu-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2ba520f5f91c2bac2bc0be7e910ca0b46beb557f4178ea8ef7c88117cc734743"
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
