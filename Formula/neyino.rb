class Neyino < Formula
  desc "The AI coding agent built for the terminal"
  homepage "https://neyino.com"
  version "0.7.0"
  license "MIT"
  depends_on "ripgrep"

  on_macos do
    on_arm do
      url "https://neyino.com/dl/0.7.0/neyino-darwin-arm64"
      sha256 "9be597ec377d287fc7bb36822308884efab24d60b2b3d5a2f5a489b2ec7e9ee0"
    end
    on_intel do
      url "https://neyino.com/dl/0.7.0/neyino-darwin-x64"
      sha256 "dfb2999e699cda6e6013407d26203cc2caba2983fcd1d2cbbdf26d3bc6c97672"
    end
  end

  on_linux do
    on_arm do
      url "https://neyino.com/dl/0.7.0/neyino-linux-arm64"
      sha256 "47b2e44b3d834aa83f7ec919394034207153766eeb2de2f8e0b3d473fd279644"
    end
    on_intel do
      url "https://neyino.com/dl/0.7.0/neyino-linux-x64"
      sha256 "e18e64ee1c3753454c61778c5acc795f1b0fb53ef19aa9c0d9eb06e43ea22b1f"
    end
  end

  def install
    chmod 0755, cached_download
    bin.install cached_download => "neyino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/neyino --version")
  end
end
