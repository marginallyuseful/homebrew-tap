class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-fa05e5f7"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-fa05e5f7/soll-macos-arm64"
    sha256 "5f73553c309f4eeceb346bf475d6eef4754bfb2bf4f08f253b64713c5d8f39d2"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-fa05e5f7/soll-linux-arm64"
      sha256 "bb64c334ab4d77609687398597c2637c85569a6d6963b3e2d8d9be7f85a78137"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-fa05e5f7/soll-linux-x64"
      sha256 "f7d8693f8445536d44507601d6abce0dd0d0dd09fb299c7bded4b519add482e1"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
