class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-fa3f2929"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-fa3f2929/soll-macos-arm64"
    sha256 "fe542bde2b8bf96f5e91bbff775c2c5731773108b0364eb94b8f51641c0e6314"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-fa3f2929/soll-linux-arm64"
      sha256 "91e22872d656205ea089a0d8cba185d6b9d65989bc2cfa021ee6b65e0e5fd2ee"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-fa3f2929/soll-linux-x64"
      sha256 "9f84ebf2474a8532823184420c792c87b43cee3d0b1722c537a83d70509f4d00"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
