class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-02479f3f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-02479f3f/soll-macos-arm64"
    sha256 "944274fd440838223fa1c71f182d213d78c181c33fe3ae87503c298ab0c1c7c3"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-02479f3f/soll-linux-arm64"
      sha256 "042359f61e268ec82f134b17b22416838449a91ef07a65369e824ebb597d86f1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-02479f3f/soll-linux-x64"
      sha256 "913582a55e7841dd35d5ae6f8430f0d301e3514b422ffe463708549318e8be0b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
