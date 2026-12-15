class Neyino < Formula
  desc "The AI coding agent built for the terminal"
  homepage "https://neyino.ai"
  version "0.7.4"
  license "MIT"
  depends_on "ripgrep"

  on_macos do
    on_arm do
      url "https://neyino.ai/dl/0.7.4/neyino-darwin-arm64"
      sha256 "5f6c7d8e058bc6c664f7c5b227a65b427d5a82e895a8dceab7d3a2057852e485"
    end
    on_intel do
      url "https://neyino.ai/dl/0.7.4/neyino-darwin-x64"
      sha256 "7da8e6c6b275c5a30048424bcf5aa93d17e54fb14ade423f3ae4f9bcf20c1031"
    end
  end

  on_linux do
    on_arm do
      url "https://neyino.ai/dl/0.7.4/neyino-linux-arm64"
      sha256 "75a1d8b4c878d3b1a28aee5e449e2531cf93738d4de947867b1806bb5df04013"
    end
    on_intel do
      url "https://neyino.ai/dl/0.7.4/neyino-linux-x64"
      sha256 "4e527822797241659b34dd5eb1098e0bc36ed9aab8fd32e2ed64b3428b2c25fa"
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
