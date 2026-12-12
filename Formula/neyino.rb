class Neyino < Formula
  desc "The AI coding agent built for the terminal"
  homepage "https://neyino.com"
  version "0.7.1"
  license "MIT"
  depends_on "ripgrep"

  on_macos do
    on_arm do
      url "https://neyino.com/dl/0.7.1/neyino-darwin-arm64"
      sha256 "1bccc5333759ee633c8b00796bfee57df236b6cb89d32e1c5b46c33b23c37eff"
    end
    on_intel do
      url "https://neyino.com/dl/0.7.1/neyino-darwin-x64"
      sha256 "cb7ada272ce36bc44259d44425023a6d01a478499e9c43fcefbd13eed176e305"
    end
  end

  on_linux do
    on_arm do
      url "https://neyino.com/dl/0.7.1/neyino-linux-arm64"
      sha256 "28912a674e5ea2648daada995f2c8d40d07f5be1d083643605a8204ec795a68e"
    end
    on_intel do
      url "https://neyino.com/dl/0.7.1/neyino-linux-x64"
      sha256 "2fb7ea6ea7a777bb5e14349a86446f88f42eaeaee6b3d5f7a094c53ad252d4bb"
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
