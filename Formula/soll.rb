class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-ef7a4545"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ef7a4545/soll-macos-arm64"
    sha256 "f98c5f22aad2433baec6d53b1ef5784037e034a217608cf8f2980c2f79d5a6a1"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ef7a4545/soll-linux-arm64"
      sha256 "be4ed70c3ae79f047480eb465851c00e096bd73a3abc2c5c14ca6f63693ac821"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ef7a4545/soll-linux-x64"
      sha256 "38e3251a9e2600d27afade45cd344cdea24f65013583bddc97ac901d987df2c8"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
