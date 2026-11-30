class Prolific < Formula
  desc "Command-line interface for Prolific"
  homepage "https://github.com/prolific-oss/cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/prolific-oss/cli/releases/download/v1.3.4/prolific-darwin-arm64"
      sha256 "ce39e471da8b1c7860840adadaa79a4c8613f1d80abc52ecc124ad51db644e36"
    end
    on_intel do
      url "https://github.com/prolific-oss/cli/releases/download/v1.3.4/prolific-darwin-amd64"
      sha256 "2b7d283d95f31319f28741a978cf79c9a34446a8b28a795726d55644de42a8fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prolific-oss/cli/releases/download/v1.3.4/prolific-linux-arm64"
      sha256 "4c895a80c801b6258bc12dcc68fc0f32dc4c3ff0def04276bf9530853f4101bd"
    end
    on_intel do
      url "https://github.com/prolific-oss/cli/releases/download/v1.3.4/prolific-linux-amd64"
      sha256 "10b01998d79fd8dddea847f5629dfdd12b329196b1bd74f7a87f5ba3e0c56b40"
    end
  end

  def install
    bin.install Dir["prolific-*"].first => "prolific"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prolific --version")
  end
end
