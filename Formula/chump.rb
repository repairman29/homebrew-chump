class Chump < Formula
  desc "Local-first coordinator for running multiple coding agents on one repository"
  homepage "https://repairman29.github.io/chump/"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/repairman29/chump/releases/download/v1.0.0/chump-aarch64-apple-darwin.tar.xz"
      sha256 "292e574eede00326e57b23ffc3dda5e6f4c457763d3c3e9d0217fece8a218eda"
    end
    if Hardware::CPU.intel?
      url "https://github.com/repairman29/chump/releases/download/v1.0.0/chump-x86_64-apple-darwin.tar.xz"
      sha256 "0a8813884140d1eeb182413d7605d55fe34a74161fc81e7e917d2575d42a6e17"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/repairman29/chump/releases/download/v1.0.0/chump-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0969aacb67d13f1c3dd0d130aa678ea6545e5ef4629db9a7c59e472c4cf4f972"
    end
    if Hardware::CPU.intel?
      url "https://github.com/repairman29/chump/releases/download/v1.0.0/chump-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "67ecb705fb38ca3d92b549bba57ff1998cc74bad2008814fed165e8043b47f8c"
    end
  end
  license "AGPL-3.0-only"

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
      bin.install "bandit-replay", "chump", "chump-consensus-aggregator-daemon", "fleet-ws-echo", "quantum-tool-choice"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "bandit-replay", "chump", "chump-consensus-aggregator-daemon", "fleet-ws-echo", "quantum-tool-choice"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "bandit-replay", "chump", "chump-consensus-aggregator-daemon", "fleet-ws-echo", "quantum-tool-choice"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "bandit-replay", "chump", "chump-consensus-aggregator-daemon", "fleet-ws-echo", "quantum-tool-choice"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end

  test do
    assert_match "chump #{version}", shell_output("#{bin}/chump --version")
  end
end
