class BitriseBuildCache < Formula
  desc "Bitrise Build Cache CLI — configure remote build cache for Gradle, Bazel, Xcode, and React Native"
  homepage "https://bitrise.io"
  version "3.20.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.20.3/bitrise-build-cache_3.20.3_darwin_arm64.tar.gz"
      sha256 "f34f007859b708b18e472603100d83fc9f9146f009899c07639085141590d965"
    end
    on_intel do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.20.3/bitrise-build-cache_3.20.3_darwin_amd64.tar.gz"
      sha256 "501b87f5b421108c8f1e6517ed0a6457dd4ac2db3654b7937545285e8468028f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.20.3/bitrise-build-cache_3.20.3_linux_arm64.tar.gz"
      sha256 "579dfae5ae4edeac1078576e022f55a72458499ced33dabd4f2249341827e204"
    end
    on_intel do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.20.3/bitrise-build-cache_3.20.3_linux_amd64.tar.gz"
      sha256 "e311340ad3d9cc64e4a446345316a153c6f2272ff80c23f5a288a459f44936a0"
    end
  end

  def install
    bin.install "bitrise-build-cache"
  end

  test do
    system "#{bin}/bitrise-build-cache", "--help"
  end
end
