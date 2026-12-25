class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-fa57ce71"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-fa57ce71/soll-macos-arm64"
    sha256 "972bceae4b88e82a16c1757dccb4ac72ceddab2d8b4279dcdf965e9accce6353"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-fa57ce71/soll-linux-arm64"
      sha256 "ed083e476e39083405fdad75bf66cd05a95083bc13a443175ea409dc65fe2440"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-fa57ce71/soll-linux-x64"
      sha256 "e8f4e8fb87b374958d978ae0d1e3c4591ec7bbf430d1a631a3ae17a58388bb62"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
