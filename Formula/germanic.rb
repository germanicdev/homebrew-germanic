class Germanic < Formula
  desc "Schema-validated binary data for AI agents"
  homepage "https://github.com/germanicdev/germanic"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/germanicdev/germanic/releases/download/v#{version}/germanic-aarch64-apple-darwin.tar.gz"
      sha256 "7b70412e8fde3f5d05e1a88695d80bc074626d57f3d0a2dab822fcf9b79992eb"
    end
    on_intel do
      url "https://github.com/germanicdev/germanic/releases/download/v#{version}/germanic-x86_64-apple-darwin.tar.gz"
      sha256 "660a3d648b59813001affb01c49e45e2127a4618f0310447278373e3040b3f16"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/germanicdev/germanic/releases/download/v#{version}/germanic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "94e4cbac4927185e64cd5f1ada3081de7ade91390275df25bfc79f7388f19258"
    end
    on_intel do
      url "https://github.com/germanicdev/germanic/releases/download/v#{version}/germanic-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2198e13dd752bbf9096072dcfcd739e5f45393d8a5f0e0d010f8b0ac52d51696"
    end
  end

  def install
    bin.install "germanic"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/germanic --version")
  end
end
