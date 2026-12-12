class Chumpd < Formula
  desc "Supervisor daemon that runs Chump fleet workers as child processes"
  homepage "https://repairman29.github.io/chump/"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/repairman29/chump/releases/download/v1.0.0/chumpd-aarch64-apple-darwin.tar.xz"
      sha256 "699cdfbc5c84c8f6211759842cae4eb4c7be4a3c3f5fbd26b685e6389cb80187"
    end
    if Hardware::CPU.intel?
      url "https://github.com/repairman29/chump/releases/download/v1.0.0/chumpd-x86_64-apple-darwin.tar.xz"
      sha256 "cacf84d80bfe2bec02cd644e7470808f15a415e24e68e652ffe13bfd305a15de"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/repairman29/chump/releases/download/v1.0.0/chumpd-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "da1c807365ca166494b58eafd486fe682b0556a816b205835f19610728e1720c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/repairman29/chump/releases/download/v1.0.0/chumpd-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e17ce760b7f3e1f8b1faa07c9e4a212c578a4de9d4abef1647affb56ea5efffa"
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
      bin.install "chumpd"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "chumpd"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "chumpd"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "chumpd"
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
    assert_match "chumpd #{version}", shell_output("#{bin}/chumpd --version")
  end
end
