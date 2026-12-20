class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-20a3f93b"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-20a3f93b/soll-macos-arm64"
    sha256 "4a412b6322adcabab9ff8ee74d5ba1441ab66bfb3d9383b32fa4fe807a61b166"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-20a3f93b/soll-linux-arm64"
      sha256 "1afecad9be11b4055360485203c2a1dd766c2c48e8b8c317f26afdef6efa4c52"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-20a3f93b/soll-linux-x64"
      sha256 "b8d16fae909977eace406a25d1f866a764be2a0070a2e9146874e7bff9e0af72"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
