class Klyro < Formula
  desc "Klyro command-line interface"
  homepage "https://klyro.security"
  version "1.11.4"

  on_macos do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.4/klyro_v1.11.4_darwin_arm64"
      sha256 "c93f30a8af4ec1540ddbfd294fc0fca5d11ca14c2d439f60d93364f993c5f94f"

      def install
        bin.install "klyro_v1.11.4_darwin_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.4/klyro_v1.11.4_darwin_amd64"
      sha256 "6a646ce011579c3e78ca8ebdc4d5a65720b4f5606dbe768c4fe82d4a75aac054"

      def install
        bin.install "klyro_v1.11.4_darwin_amd64" => "klyro"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.4/klyro_v1.11.4_linux_arm64"
      sha256 "d89adafe7895f0722e017f73d5446663850fbaed513cc82d1ae53391f89d4ba6"

      def install
        bin.install "klyro_v1.11.4_linux_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.4/klyro_v1.11.4_linux_amd64"
      sha256 "bf30cdc6ce08e011176e1a0e18bd77c21c78f0fd17e1b14a0fdc7e21289113f9"

      def install
        bin.install "klyro_v1.11.4_linux_amd64" => "klyro"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/klyro version")
  end
end
