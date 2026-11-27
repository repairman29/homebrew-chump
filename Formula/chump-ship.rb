class ChumpShip < Formula
  desc "Ship trait + ManualShipPath for Chump's ship pipeline (INFRA-1229 planner + INFRA-2001 Phase 2 executor); concrete impl with PID-locked single-instance fixing INFRA-1532 by construction"
  homepage "https://github.com/repairman29/chump/tree/main/crates/chump-ship"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/repairman29/chump/releases/download/v1.0.0/chump-ship-aarch64-apple-darwin.tar.xz"
      sha256 "23452b5d57cf57e463778195f667c2438130ea4bf34cb2c8e66bc18c143eeaad"
    end
    if Hardware::CPU.intel?
      url "https://github.com/repairman29/chump/releases/download/v1.0.0/chump-ship-x86_64-apple-darwin.tar.xz"
      sha256 "d667080afd7ebcbc155acf41fe8c8961c0571ef2c35c7b30bfc189a45db14905"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/repairman29/chump/releases/download/v1.0.0/chump-ship-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f05029e00f0277695bd7a815541c65750bc85b08e28ca1b7a4409881c7040b8b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/repairman29/chump/releases/download/v1.0.0/chump-ship-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9c990f5c729b4a1bef19001cc4123bde062d7ce364da358b545f6248e79f65bb"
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
      bin.install "chump-ship"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "chump-ship"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "chump-ship"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "chump-ship"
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
