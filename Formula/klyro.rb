class Klyro < Formula
  desc "Klyro command-line interface"
  homepage "https://klyro.security"
  version "1.11.7"

  on_macos do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.7/klyro_v1.11.7_darwin_arm64"
      sha256 "7e31e14a28a2e90606fa21f04ecbc474fe94113e7fd9140feb1429eee42592c0"

      def install
        bin.install "klyro_v1.11.7_darwin_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.7/klyro_v1.11.7_darwin_amd64"
      sha256 "91991d9a2da6c9d28c175cd37413c5bde29a8c51f01d785ba4aed76d7259375f"

      def install
        bin.install "klyro_v1.11.7_darwin_amd64" => "klyro"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.7/klyro_v1.11.7_linux_arm64"
      sha256 "0f8daca94cbf386be9b4da74a6231cc79ee4e0b3d0bca7e7993c5e0cbfab32c5"

      def install
        bin.install "klyro_v1.11.7_linux_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.7/klyro_v1.11.7_linux_amd64"
      sha256 "98d4db0eb58b86623615a2de9eae6b0a507ac04884086011d63f36e04327fd85"

      def install
        bin.install "klyro_v1.11.7_linux_amd64" => "klyro"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/klyro version")
  end
end
