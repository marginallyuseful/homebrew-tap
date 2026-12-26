class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-2819b41f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-2819b41f/soll-macos-arm64"
    sha256 "685dfb1304b2af69652a7a056cfe6de4a4ce6c29f7802d211f0932f1c22e51eb"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-2819b41f/soll-linux-arm64"
      sha256 "6e2e8b8696a6ce883c98a9da0c093a60fa59417a548f55c47d54a6bc574b5da5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-2819b41f/soll-linux-x64"
      sha256 "b50f4f76b90c70d5b7d983226a3264bf03f1ea51783836a9a89e7bcb458d3ec2"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
