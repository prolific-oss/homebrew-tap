class Prolific < Formula
  desc "Command-line interface for Prolific"
  homepage "https://github.com/prolific-oss/cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/prolific-oss/cli/releases/download/v1.3.6/prolific-darwin-arm64"
      sha256 "1b268a3122e6a384c3ef0afb6082e402370f563b320bc200c7cfc6ec1c529ffb"
    end
    on_intel do
      url "https://github.com/prolific-oss/cli/releases/download/v1.3.6/prolific-darwin-amd64"
      sha256 "a8d01e2cc7ae275f24ae188af6f4793c1f008d53d364f1957be90f700b204f6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prolific-oss/cli/releases/download/v1.3.6/prolific-linux-arm64"
      sha256 "2e6105dc36fb2ee8d59f025dfaa28d012390475bd34896c5b39f28c2efe4048e"
    end
    on_intel do
      url "https://github.com/prolific-oss/cli/releases/download/v1.3.6/prolific-linux-amd64"
      sha256 "9a8e71f98ebe82a2cf2f5333030a92256b292d17f364f6f43ebcf1c426fbbad3"
    end
  end

  def install
    bin.install Dir["prolific-*"].first => "prolific"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prolific --version")
  end
end
