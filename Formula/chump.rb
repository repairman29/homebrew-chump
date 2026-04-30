class Chump < Formula
  desc "Self-hosted Rust agent: OpenAI-compatible inference, rich tools, SQLite state, optional web PWA and Discord"
  homepage "https://repairman29.github.io/chump/"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/repairman29/chump/releases/download/v0.1.1/chump-aarch64-apple-darwin.tar.xz"
      sha256 "7ecd0aa8684417fe2829f998f0716913bbfab1ce21a3c2d42ba47e0d63e3dac8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/repairman29/chump/releases/download/v0.1.1/chump-x86_64-apple-darwin.tar.xz"
      sha256 "a4b56ccb3f51742172a3ad35326e180202a1687e7331eaf840606fb75d1e98e2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/repairman29/chump/releases/download/v0.1.1/chump-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f4de6c08dfec5d9e0f7353864bf50d3385e7bbf0aa1e5698405c1608fe5d9ed0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/repairman29/chump/releases/download/v0.1.1/chump-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7eccbb03007d8b20b55556e7f9f62ba69f7efa3145c39b8b91c3a344fc40abc9"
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
      bin.install "chump", "fleet-ws-echo", "quantum-tool-choice"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "chump", "fleet-ws-echo", "quantum-tool-choice"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "chump", "fleet-ws-echo", "quantum-tool-choice"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "chump", "fleet-ws-echo", "quantum-tool-choice"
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
