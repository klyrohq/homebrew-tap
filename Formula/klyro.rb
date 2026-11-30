class Klyro < Formula
  desc "Klyro command-line interface"
  homepage "https://klyro.security"
  version "1.11.1"

  on_macos do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.1/klyro_v1.11.1_darwin_arm64"
      sha256 "331c275e39331695c5f8c486af4a725886e773be162c902b52b7df1d6ec2e216"

      def install
        bin.install "klyro_v1.11.1_darwin_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.1/klyro_v1.11.1_darwin_amd64"
      sha256 "dbdec7b10b0a80e18fb744adcfd2be9fbbc3bda82707e6bd082946c29886035f"

      def install
        bin.install "klyro_v1.11.1_darwin_amd64" => "klyro"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.1/klyro_v1.11.1_linux_arm64"
      sha256 "c6a8a3aea5e7c4736d5ce95d2f7046a50d8edc332dc1cdace4ff09020aad4642"

      def install
        bin.install "klyro_v1.11.1_linux_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.1/klyro_v1.11.1_linux_amd64"
      sha256 "9a27ae1bbf6bdcff83b0134121e53757f8f6d3cc0384ce9ea2d1ce365295e349"

      def install
        bin.install "klyro_v1.11.1_linux_amd64" => "klyro"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/klyro version")
  end
end
