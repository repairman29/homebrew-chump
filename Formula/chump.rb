class Chump < Formula
  desc "Self-hosted Rust agent: OpenAI-compatible inference, rich tools, SQLite state, optional web PWA and Discord"
  homepage "https://repairman29.github.io/chump/"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/repairman29/chump/releases/download/v0.1.2/chump-aarch64-apple-darwin.tar.xz"
      sha256 "d2f12693be78cf68864673026c028b3b284479a2dcdcd8354174c61ef0092ab9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/repairman29/chump/releases/download/v0.1.2/chump-x86_64-apple-darwin.tar.xz"
      sha256 "924466563c4e6e96704e21f122e67699a3db89b28ea75a0711913e92d99bd422"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/repairman29/chump/releases/download/v0.1.2/chump-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7fc524b905dd48c45bae903996966998af63070c4b1f7fc17213a444a908b315"
    end
    if Hardware::CPU.intel?
      url "https://github.com/repairman29/chump/releases/download/v0.1.2/chump-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e6eab6454d001d53d73f366e3204ff4f892b949c2b032e6d4165128ea389d667"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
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
      bin.install "bandit-replay", "chump", "fleet-ws-echo", "quantum-tool-choice"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "bandit-replay", "chump", "fleet-ws-echo", "quantum-tool-choice"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "bandit-replay", "chump", "fleet-ws-echo", "quantum-tool-choice"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "bandit-replay", "chump", "fleet-ws-echo", "quantum-tool-choice"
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
