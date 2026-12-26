class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-6065b511"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-6065b511/soll-macos-arm64"
    sha256 "5558cb1b9d7c6c8a1945e972d885af5221ae9ba7b62f4530c48c3e3ede0620e7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-6065b511/soll-linux-arm64"
      sha256 "db12495eb9d228c4aa3d056a5daf80a3c19e0fd898814f96085d4f66faddb04b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-6065b511/soll-linux-x64"
      sha256 "6d1ce4780f6caf902fbe39b5164196227261ae1872b03c79f4578d6f519c81df"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
