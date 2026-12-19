class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-7f014f16"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-7f014f16/soll-macos-arm64"
    sha256 "19d649936739ad4e5b7a20aa9c8a47f75f6df04a800375323ba6ee2b3d037080"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-7f014f16/soll-linux-arm64"
      sha256 "ece0f43eec2e05c9fb0bac59d9fe7094e44bb9b16e5ac332d72b4af5cd0dc778"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-7f014f16/soll-linux-x64"
      sha256 "2e820971e28dd3bf7bb2d77be11b8ca6195651866d780e66179771ad431f1a43"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
