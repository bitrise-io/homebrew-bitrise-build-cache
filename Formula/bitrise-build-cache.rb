class BitriseBuildCache < Formula
  desc "Bitrise Build Cache CLI — configure remote build cache for Gradle, Bazel, Xcode, and React Native"
  homepage "https://bitrise.io"
  version "3.21.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.21.0/bitrise-build-cache_3.21.0_darwin_arm64.tar.gz"
      sha256 "10e1c159eac22684c3ceb7962fc6d26c478d54d8291b3bfaa2b60546117b803d"
    end
    on_intel do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.21.0/bitrise-build-cache_3.21.0_darwin_amd64.tar.gz"
      sha256 "1b1ee397e71914238b3f9d52ce10779d648d3b707d00de45790dfbcabf1d9659"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.21.0/bitrise-build-cache_3.21.0_linux_arm64.tar.gz"
      sha256 "c5769600c7969deef58b0884b89c69b70f2635faa33a1fb45235e456f7f3d1e5"
    end
    on_intel do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.21.0/bitrise-build-cache_3.21.0_linux_amd64.tar.gz"
      sha256 "ebdfd85d583835b948592a2b7ae7fa101deb6f4aae4c6b302b781230ee337024"
    end
  end

  def install
    bin.install "bitrise-build-cache"
  end

  test do
    system "#{bin}/bitrise-build-cache", "--help"
  end
end
