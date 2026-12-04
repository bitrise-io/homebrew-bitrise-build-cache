class BitriseBuildCache < Formula
  desc "Bitrise Build Cache CLI — configure remote build cache for Gradle, Bazel, Xcode, and React Native"
  homepage "https://bitrise.io"
  version "3.22.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.22.0/bitrise-build-cache_3.22.0_darwin_arm64.tar.gz"
      sha256 "f39b8197a1c6c779d64b33ca210abd40d9cf7e4d5732782327843b8302ef1d39"
    end
    on_intel do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.22.0/bitrise-build-cache_3.22.0_darwin_amd64.tar.gz"
      sha256 "53b5a8c8e8c083e89e8d34a032251b6d3f7c1e24cf782f16c1c9ff8c99ab7d97"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.22.0/bitrise-build-cache_3.22.0_linux_arm64.tar.gz"
      sha256 "3ee142f5bd60a0b0f86099064016cfffff2c409bb075fec978fb28cf927ff916"
    end
    on_intel do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.22.0/bitrise-build-cache_3.22.0_linux_amd64.tar.gz"
      sha256 "324344292bde878ef3cdda6ec76a36ed05e5c7434e63c9717bb790f2bce7bcf1"
    end
  end

  def install
    bin.install "bitrise-build-cache"
  end

  test do
    system "#{bin}/bitrise-build-cache", "--help"
  end
end
