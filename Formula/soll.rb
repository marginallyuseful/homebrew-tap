class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-7044fcef"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-7044fcef/soll-macos-arm64"
    sha256 "ec69883f4e06e757bfe874403653811c7a1f5ba8925e74966f3e70731af159ba"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-7044fcef/soll-linux-arm64"
      sha256 "1735780f3aaa107069a29167504d74e1eb6298d96c36ff5a027b6486ec19cd5a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-7044fcef/soll-linux-x64"
      sha256 "1d1219ea02c0cfe3bab4edd5c8a5a4fb02057c6a509dd1ac8474422825d7ea8b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
