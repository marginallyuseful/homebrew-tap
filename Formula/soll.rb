class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-16e5ddb6"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-16e5ddb6/soll-macos-arm64"
    sha256 "2ecb0f5781b7d5b8c43bfcc6cb038d503ab3e2f2ec0acfd69ef1b3d02862e2f1"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-16e5ddb6/soll-linux-arm64"
      sha256 "b4e9cc977a5482a0af75103d8a1de527b8e2e2c41fdf94e6fe9a2f37cd53a50c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-16e5ddb6/soll-linux-x64"
      sha256 "23be304ab3cc991a9ef690094ac982b4a1637cb2db276c361e0e2ceee2ba2e20"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
