class Klyro < Formula
  desc "Klyro command-line interface"
  homepage "https://klyro.security"
  version "1.11.11"

  on_macos do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.11/klyro_v1.11.11_darwin_arm64"
      sha256 "cab1073dd34a4f986a5234b948bd5988a1f835e0d7906a6c328b9a794c750f86"

      def install
        bin.install "klyro_v1.11.11_darwin_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.11/klyro_v1.11.11_darwin_amd64"
      sha256 "5d013b05415d76c17a216ce7db696d29f0ba56b98d69bc699d414ba44c831a1d"

      def install
        bin.install "klyro_v1.11.11_darwin_amd64" => "klyro"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.11/klyro_v1.11.11_linux_arm64"
      sha256 "b13357a5f33319c5c3236d965f84f91d67a09ced53fda93d14497284f0653270"

      def install
        bin.install "klyro_v1.11.11_linux_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.11/klyro_v1.11.11_linux_amd64"
      sha256 "2fa62474378e9556040c0556b0cacfd75d638e43d1fea1c6efa3ba91e8e48283"

      def install
        bin.install "klyro_v1.11.11_linux_amd64" => "klyro"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/klyro version")
  end
end
