class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-958fed36"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-958fed36/soll-macos-arm64"
    sha256 "8d69248d4593f2b7b13b3da4d082b33445d12e273e5c804d1272d94639a72cce"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-958fed36/soll-linux-arm64"
      sha256 "748a965feccf8552c29e5251e7854c7cec90830ab3c1929554b4d2ab0842d7cf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-958fed36/soll-linux-x64"
      sha256 "fc31d12892120f7ee0ab1d5124ee7adc18b4d0a76ab5162c765e8360dbfa8e15"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
