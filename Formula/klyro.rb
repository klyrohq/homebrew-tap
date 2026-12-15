class Klyro < Formula
  desc "Klyro command-line interface"
  homepage "https://klyro.security"
  version "1.12.0"

  on_macos do
    on_arm do
      url "https://get.klyro.security/cli/v1.12.0/klyro_v1.12.0_darwin_arm64"
      sha256 "6bdbd562d548b765efbb48c55307806398a716601f6be023b1245241b3d03fd0"

      def install
        bin.install "klyro_v1.12.0_darwin_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.12.0/klyro_v1.12.0_darwin_amd64"
      sha256 "864a5c2800e64dd4b454e1787503f294ce6d0597f30a41ccba6eb1d1faebd01a"

      def install
        bin.install "klyro_v1.12.0_darwin_amd64" => "klyro"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://get.klyro.security/cli/v1.12.0/klyro_v1.12.0_linux_arm64"
      sha256 "0c3f91da9594e05330d8cab16d065bf24659218ee613ab4a25f7c4bf2d9b0290"

      def install
        bin.install "klyro_v1.12.0_linux_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.12.0/klyro_v1.12.0_linux_amd64"
      sha256 "cacc9d0ab0edf5259e41ee1a10d78a4de6e9180d16d50fe1c8b669c98e11a10d"

      def install
        bin.install "klyro_v1.12.0_linux_amd64" => "klyro"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/klyro version")
  end
end
