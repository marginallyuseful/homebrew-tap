class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-043eda64"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-043eda64/soll-macos-arm64"
    sha256 "f16fdec8f2868a9ec79cde0e25d90e117513ef661868efc33c5f9b0314e11328"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-043eda64/soll-linux-arm64"
      sha256 "3921b6a0a6fc4bd4b534ddd137cd0dbb09feec001203c882057240f15c921776"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-043eda64/soll-linux-x64"
      sha256 "66003eb0975250e320dce075bee48e75633b8f0bc342c2decc8647e742711026"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
