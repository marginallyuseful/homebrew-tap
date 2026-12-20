class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-f44fe8e9"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f44fe8e9/soll-macos-arm64"
    sha256 "c0df578bb798f727b7320b7405983ea9059ad5b4f3b428fb95e6f8247c53b3e6"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f44fe8e9/soll-linux-arm64"
      sha256 "f28debb8ce7d305ff06447757bb8fdc4245c5b3ce0e3d320696f0a6db472b489"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f44fe8e9/soll-linux-x64"
      sha256 "c1fbc0528565de690b6d94e5a6d3e66ce278cff1ebf491baad49b1045dfde523"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
