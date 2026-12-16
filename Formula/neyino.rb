class Neyino < Formula
  desc "The AI coding agent built for the terminal"
  homepage "https://neyino.ai"
  version "0.7.4"
  license "MIT"
  depends_on "ripgrep"

  on_macos do
    on_arm do
      url "https://neyino.ai/dl/0.7.4/neyino-darwin-arm64"
      sha256 "b2c9cd154ff25e05491ae44d7f6459a05d251bf16ae9a00aa0e02227013b5658"
    end
    on_intel do
      url "https://neyino.ai/dl/0.7.4/neyino-darwin-x64"
      sha256 "d0d840bde033ce9abd80fed7531e5fa1797c38632a676f315da943554961c821"
    end
  end

  on_linux do
    on_arm do
      url "https://neyino.ai/dl/0.7.4/neyino-linux-arm64"
      sha256 "191d14dea88edd510edf4cb8733753984c7883672a930b53eea8301de4024a77"
    end
    on_intel do
      url "https://neyino.ai/dl/0.7.4/neyino-linux-x64"
      sha256 "e4116eadc536dc3ea8f0178982383a4d11e5872d571fc5c2df7faa1ad9b39b8f"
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
