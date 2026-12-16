class BitriseBuildCache < Formula
  desc "Bitrise Build Cache CLI — configure remote build cache for Gradle, Bazel, Xcode, and React Native"
  homepage "https://bitrise.io"
  version "3.25.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.25.0/bitrise-build-cache_3.25.0_darwin_arm64.tar.gz"
      sha256 "a5496e519c50a744403592742b2a8a38d45d6743b0c0f1ae1ce398430c4caf4b"
    end
    on_intel do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.25.0/bitrise-build-cache_3.25.0_darwin_amd64.tar.gz"
      sha256 "08b7365d135bdd68b98ac53774c1cc31440c2f5ac9d145451a0ad4577ab38829"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.25.0/bitrise-build-cache_3.25.0_linux_arm64.tar.gz"
      sha256 "2cf7f0222db1659aa544476af3edf9dc5fb838e2fd1f6b43576f96a191a67917"
    end
    on_intel do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.25.0/bitrise-build-cache_3.25.0_linux_amd64.tar.gz"
      sha256 "af89c2d3285bb0873c87f7906aca9530aa357eef28acc4cd1d1bebf0ce419eb7"
    end
  end

  def install
    bin.install "bitrise-build-cache"
  end

  test do
    system "#{bin}/bitrise-build-cache", "--help"
  end
end
