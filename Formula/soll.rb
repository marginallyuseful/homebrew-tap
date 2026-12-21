class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-25e8090f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-25e8090f/soll-macos-arm64"
    sha256 "1948c1b01da0101c0524c4ab9271e16ace4dbab536404095370886174cce7b39"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-25e8090f/soll-linux-arm64"
      sha256 "18cbe867ccb5da7b157b0497aa38718151a614d0cd798a951f1d158bd2b533b0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-25e8090f/soll-linux-x64"
      sha256 "152e11c2b5ef71c2215c7e21c41d34ab8e1ad4db77c2c88de72d3ed51fb2ef79"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
