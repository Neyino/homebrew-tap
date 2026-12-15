class Neyino < Formula
  desc "The AI coding agent built for the terminal"
  homepage "https://neyino.ai"
  version "0.7.3"
  license "MIT"
  depends_on "ripgrep"

  on_macos do
    on_arm do
      url "https://neyino.ai/dl/0.7.3/neyino-darwin-arm64"
      sha256 "259513101275f9af3d94471b4497c95897d7a1e6867e7137385df4a5fa2c8015"
    end
    on_intel do
      url "https://neyino.ai/dl/0.7.3/neyino-darwin-x64"
      sha256 "f8737c101445e35754b65e056eda76ce86bdba112c6fd4aca1c50934b58882f6"
    end
  end

  on_linux do
    on_arm do
      url "https://neyino.ai/dl/0.7.3/neyino-linux-arm64"
      sha256 "03832ae26a24ed2d60bdab66f142d61fc5f45c53ba021c4c4ac4dee8936bcd27"
    end
    on_intel do
      url "https://neyino.ai/dl/0.7.3/neyino-linux-x64"
      sha256 "df45e8b3c7539fb12a9a9f4c400ea99968722febd6b3967e19877f1e4156dc59"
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
