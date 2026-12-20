class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-2491ddb5"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-2491ddb5/soll-macos-arm64"
    sha256 "8f0ed1dc7a13fd9985776352285bef1dd224b7f0d47fba6589fc130e7135c159"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-2491ddb5/soll-linux-arm64"
      sha256 "cc937affb977ded91eb40ee48502742bce8fba1c7daf69ac9f3373b398f7b297"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-2491ddb5/soll-linux-x64"
      sha256 "44fe56afc999239b2a996569ec7ddbcdf9bbbd916dd597d613a9b9efea403914"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
