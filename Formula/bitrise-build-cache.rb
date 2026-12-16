class BitriseBuildCache < Formula
  desc "Bitrise Build Cache CLI — configure remote build cache for Gradle, Bazel, Xcode, and React Native"
  homepage "https://bitrise.io"
  version "3.24.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.24.0/bitrise-build-cache_3.24.0_darwin_arm64.tar.gz"
      sha256 "51ca612b05c4141bad02aab19126695349785ca6550924649c1f22890203a082"
    end
    on_intel do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.24.0/bitrise-build-cache_3.24.0_darwin_amd64.tar.gz"
      sha256 "6d8d827bbd0ec0b35446b86b2b63979cf461450b707a2872bd36fc5b9e268ae6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.24.0/bitrise-build-cache_3.24.0_linux_arm64.tar.gz"
      sha256 "0628bca3a34ecd854a6af871a4d861f63310358f69950c25e28d6a638328a386"
    end
    on_intel do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.24.0/bitrise-build-cache_3.24.0_linux_amd64.tar.gz"
      sha256 "8d5940f760af432d9091a381bf57b7d58fcda27438a00ede448049f5d7cb18e5"
    end
  end

  def install
    bin.install "bitrise-build-cache"
  end

  test do
    system "#{bin}/bitrise-build-cache", "--help"
  end
end
