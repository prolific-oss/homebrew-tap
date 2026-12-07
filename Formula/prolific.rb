class Prolific < Formula
  desc "Command-line interface for Prolific"
  homepage "https://github.com/prolific-oss/cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/prolific-oss/cli/releases/download/v1.3.5/prolific-darwin-arm64"
      sha256 "33593a7987d048112b860dd1c6f1d0e405f461427288436e4f8d5b4de6518239"
    end
    on_intel do
      url "https://github.com/prolific-oss/cli/releases/download/v1.3.5/prolific-darwin-amd64"
      sha256 "02f4a72ae3f5780861073fae5f14da3f0399fbbe6903b269630e47fdb9bb293c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prolific-oss/cli/releases/download/v1.3.5/prolific-linux-arm64"
      sha256 "e5a94f4691b08f7d7fa9380d69d1e3371070a83f9b4d94dd286c5302bab0a45c"
    end
    on_intel do
      url "https://github.com/prolific-oss/cli/releases/download/v1.3.5/prolific-linux-amd64"
      sha256 "e3870cfd094ae1de2fdc20410ebf43f5e7e9f33c6b659ada4ae08ce9a9b39f11"
    end
  end

  def install
    bin.install Dir["prolific-*"].first => "prolific"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prolific --version")
  end
end
