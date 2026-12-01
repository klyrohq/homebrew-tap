class Klyro < Formula
  desc "Klyro command-line interface"
  homepage "https://klyro.security"
  version "1.11.3"

  on_macos do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.3/klyro_v1.11.3_darwin_arm64"
      sha256 "b02aa81884f87a9b95b44d92f96511f53ea8652ef1028a92c74f3da43c09a1dc"

      def install
        bin.install "klyro_v1.11.3_darwin_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.3/klyro_v1.11.3_darwin_amd64"
      sha256 "7846e5da73cf1d05f1f068a6459cdb9c5f4f4836cf8ff344c4746036373d15a2"

      def install
        bin.install "klyro_v1.11.3_darwin_amd64" => "klyro"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.3/klyro_v1.11.3_linux_arm64"
      sha256 "d03b5dfb5ec6d53828ce853228055323c13f5d0ec788eeb5e7d0751738491077"

      def install
        bin.install "klyro_v1.11.3_linux_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.3/klyro_v1.11.3_linux_amd64"
      sha256 "39f164db5604163c21607f845a8e7dfe9eb9d32ba1b8c612f4230ddd3679d4ec"

      def install
        bin.install "klyro_v1.11.3_linux_amd64" => "klyro"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/klyro version")
  end
end
