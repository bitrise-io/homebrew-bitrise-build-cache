class BitriseBuildCache < Formula
  desc "Bitrise Build Cache CLI — configure remote build cache for Gradle, Bazel, Xcode, and React Native"
  homepage "https://bitrise.io"
  version "3.23.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.23.0/bitrise-build-cache_3.23.0_darwin_arm64.tar.gz"
      sha256 "f527c4909d5ace448d391fd9528c3f35657bf678b63fb7e5b48eb7599d9fdd60"
    end
    on_intel do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.23.0/bitrise-build-cache_3.23.0_darwin_amd64.tar.gz"
      sha256 "1cd81a0ceb829561e404b1e6c15bedc4a24e38399619234c817109e629e11dcf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.23.0/bitrise-build-cache_3.23.0_linux_arm64.tar.gz"
      sha256 "f17a4e6cf64aae28365367e196a244edab018df477b6cbb899f90533c16d70a7"
    end
    on_intel do
      url "https://github.com/bitrise-io/bitrise-build-cache-cli/releases/download/v3.23.0/bitrise-build-cache_3.23.0_linux_amd64.tar.gz"
      sha256 "3295729220ea45c30ce316f9bb8b8a17dcb029cc76bb04eddf2b3fedc997863c"
    end
  end

  def install
    bin.install "bitrise-build-cache"
  end

  test do
    system "#{bin}/bitrise-build-cache", "--help"
  end
end
