class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-07032905"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-07032905/soll-macos-arm64"
    sha256 "88b67ea3f851a6048c912d61d03153fd908a2b650881619c6ddaf8ca8e7aea71"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-07032905/soll-linux-arm64"
      sha256 "2c8422e66ddc2b49b26e7a51c2c9b56ee970fc421d7ba851fb319885fbfd00dd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-07032905/soll-linux-x64"
      sha256 "1466da2d9b1624e03b70ecdf37ff0149bcc8f0abfc47d3148f22beb0edbc62e6"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
