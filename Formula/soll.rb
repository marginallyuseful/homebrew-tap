class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-57f40d05"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-57f40d05/soll-macos-arm64"
    sha256 "6ec2e35f0f3d857f704e28591136b55d1cffdeeb661081ae526d3b5ea1e7d641"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-57f40d05/soll-linux-arm64"
      sha256 "d6df5fdf8f64f7af9afdfaffea03eded5f9f5e3b58e87389c77fde369d09474c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-57f40d05/soll-linux-x64"
      sha256 "0370935b8abff713e3875ad985224a688c74f7d7c91dba19dd0fdbadc4000361"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
