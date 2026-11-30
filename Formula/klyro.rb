class Klyro < Formula
  desc "Klyro command-line interface"
  homepage "https://klyro.security"
  version "1.11.2"

  on_macos do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.2/klyro_v1.11.2_darwin_arm64"
      sha256 "b33619f70ebbed7e8536c506a10a82e00db5a0104512ce7b1d3eeae2502ccd55"

      def install
        bin.install "klyro_v1.11.2_darwin_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.2/klyro_v1.11.2_darwin_amd64"
      sha256 "a2f54c48655b4c7ac46170d5dbf88485d35e5be7b3ff9763cfea4d9c2c6438b5"

      def install
        bin.install "klyro_v1.11.2_darwin_amd64" => "klyro"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.2/klyro_v1.11.2_linux_arm64"
      sha256 "25ab36b41e356477c3cbaa04a9d22249c08277399ca556640c9a736f84728135"

      def install
        bin.install "klyro_v1.11.2_linux_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.2/klyro_v1.11.2_linux_amd64"
      sha256 "92237f35568a4f5d20d89e7696de7b25e2b0a9717a513da4be069b0acfe7054f"

      def install
        bin.install "klyro_v1.11.2_linux_amd64" => "klyro"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/klyro version")
  end
end
