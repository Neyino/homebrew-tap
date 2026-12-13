class Neyino < Formula
  desc "The AI coding agent built for the terminal"
  homepage "https://neyino.com"
  version "0.7.2"
  license "MIT"
  depends_on "ripgrep"

  on_macos do
    on_arm do
      url "https://neyino.com/dl/0.7.2/neyino-darwin-arm64"
      sha256 "c4b5b0933fc7c20b3774c8e797f5068c7bf7bce02c97c03890b683c1f42182c8"
    end
    on_intel do
      url "https://neyino.com/dl/0.7.2/neyino-darwin-x64"
      sha256 "8a57e5515bb1540437ecfda75e2f4e9616bbd6e3936d08da5b0b7fd87e422a6f"
    end
  end

  on_linux do
    on_arm do
      url "https://neyino.com/dl/0.7.2/neyino-linux-arm64"
      sha256 "ec725386f7f146fc319251e923ad72fa5bb2f732840ad1d72a60c30675b05f7f"
    end
    on_intel do
      url "https://neyino.com/dl/0.7.2/neyino-linux-x64"
      sha256 "e0465afad5ad67b5991d64c0bb58a8f9d57a2144b50de6a25c7dab4f947ee165"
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
