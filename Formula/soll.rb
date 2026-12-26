class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-3e4c675f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-3e4c675f/soll-macos-arm64"
    sha256 "62914873fcd518cb14f1b8303df08e85387d34a59f26b4631668c446e74ba8d2"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-3e4c675f/soll-linux-arm64"
      sha256 "bd096271ffbad695153b6494e0e8a2bd621cee06da071e8299615f50d9437603"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-3e4c675f/soll-linux-x64"
      sha256 "fd714af383172a676f37da98bdca6003fc24b13ea01ded670b78a9cfc400cb71"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
