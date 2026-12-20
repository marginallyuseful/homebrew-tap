class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-cb14b6c6"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-cb14b6c6/soll-macos-arm64"
    sha256 "c32a1e1593c65939b601f01f7117349896364e680af5117a8b73b84219cc684a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-cb14b6c6/soll-linux-arm64"
      sha256 "91df957056f67850b171a835a57e54b5dc665661474350c9bc0c39b4f94c90c8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-cb14b6c6/soll-linux-x64"
      sha256 "da0e948e2629723f6a791b64a7a539fffc5ac3bd55fc37d7268a7f71d5812edb"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
