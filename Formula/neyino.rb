class Neyino < Formula
  desc "The AI coding agent built for the terminal"
  homepage "https://neyino.ai"
  version "0.7.6"
  license "MIT"
  depends_on "ripgrep"

  on_macos do
    on_arm do
      url "https://neyino.ai/dl/0.7.6/neyino-darwin-arm64"
      sha256 "a6afdf15caf17f21bb9db4e0ac6453a20fd12c5c19731763aae769948b3a2c7d"
    end
    on_intel do
      url "https://neyino.ai/dl/0.7.6/neyino-darwin-x64"
      sha256 "5546d34fc5b619bfb64c580ff572b3d093514d26b0a6a019c2e575289fc9d23c"
    end
  end

  on_linux do
    on_arm do
      url "https://neyino.ai/dl/0.7.6/neyino-linux-arm64"
      sha256 "8fa8a63d542d0cb41220ab11a1d8f48fd7917807c9172d257da9ab8c2cb2f308"
    end
    on_intel do
      url "https://neyino.ai/dl/0.7.6/neyino-linux-x64"
      sha256 "6c9884b331b1ddb7b6de092526c994f71d1f0935f4169c15a2c90a39f1bbe007"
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
