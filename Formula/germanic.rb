class Germanic < Formula
  desc "Schema-validated binary data for AI agents"
  homepage "https://github.com/germanicdev/germanic"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/germanicdev/germanic/releases/download/v#{version}/germanic-aarch64-apple-darwin.tar.gz"
      sha256 "8fc50d103f29befa5723df63baa096a501da93b07087c9d0e1103eb1da93d3a3"
    end
    on_intel do
      url "https://github.com/germanicdev/germanic/releases/download/v#{version}/germanic-x86_64-apple-darwin.tar.gz"
      sha256 "52274ff0a4f69e5e1f7206111d5c4d61dfb7120fc2decfc1cdacc5d9d6c767d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/germanicdev/germanic/releases/download/v#{version}/germanic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aeb671eaea7e3bb7bba51c7a22e52a266b3ec8df96b8060911ab846236e0f32a"
    end
    on_intel do
      url "https://github.com/germanicdev/germanic/releases/download/v#{version}/germanic-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c8e884b69fedf4277ee01e875ff6c8252e3fb6f4b232966b2f5d3f338c84b93b"
    end
  end

  def install
    bin.install "germanic"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/germanic --version")
  end
end
