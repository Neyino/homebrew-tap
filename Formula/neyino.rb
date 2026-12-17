class Neyino < Formula
  desc "The AI coding agent built for the terminal"
  homepage "https://neyino.ai"
  version "0.7.5"
  license "MIT"
  depends_on "ripgrep"

  on_macos do
    on_arm do
      url "https://neyino.ai/dl/0.7.5/neyino-darwin-arm64"
      sha256 "b6745292e3c3ebd361bfb96b8f2a9604c0730226afbabd6d70b64c4a49d4a305"
    end
    on_intel do
      url "https://neyino.ai/dl/0.7.5/neyino-darwin-x64"
      sha256 "8f55fb32d6a63310955c9e0e4c747f9fab1576f9871b06f706be88fd7dcdcf6f"
    end
  end

  on_linux do
    on_arm do
      url "https://neyino.ai/dl/0.7.5/neyino-linux-arm64"
      sha256 "9c3105a51e6a097210036b45392f7faac3cb867b8a864e89d82a8aec72dd4f6c"
    end
    on_intel do
      url "https://neyino.ai/dl/0.7.5/neyino-linux-x64"
      sha256 "a6e9aafc9b7b99b3b9f7458274a29e716279fc7b8924400663fd85c06e60e4a3"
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
