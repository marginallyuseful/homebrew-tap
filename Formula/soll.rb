class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-eb981f60"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-eb981f60/soll-macos-arm64"
    sha256 "dece06f833d0a6da4cf916b8de9df276d6ca99c0c72e913aadb2aae829b4c953"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-eb981f60/soll-linux-arm64"
      sha256 "15aedad72bfd15936974fe309ecf435c165b7f06ea5d4e9750dd66a8d6732588"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-eb981f60/soll-linux-x64"
      sha256 "dbc40c8418d1da0dae5db70e181c987246516e449e9489fbe2ee360960ae32a8"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
