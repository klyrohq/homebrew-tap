class Klyro < Formula
  desc "Klyro command-line interface"
  homepage "https://klyro.security"
  version "1.11.0"

  on_macos do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.0/klyro_v1.11.0_darwin_arm64"
      sha256 "e2fa510c82a15f799a01426647a885dce646a2f227883e06f0c633af3da869e2"

      def install
        bin.install "klyro_v1.11.0_darwin_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.0/klyro_v1.11.0_darwin_amd64"
      sha256 "aafb7d60d4c07596a3423d376c633aad9506255f3e9cab890ba36a748d94f9b5"

      def install
        bin.install "klyro_v1.11.0_darwin_amd64" => "klyro"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.0/klyro_v1.11.0_linux_arm64"
      sha256 "32a3dc3712d4a05e971b0c036cc3376a8e759086e1eb0641d217a54a87ebf639"

      def install
        bin.install "klyro_v1.11.0_linux_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.0/klyro_v1.11.0_linux_amd64"
      sha256 "929c6856962c0f530e36fa9988ef507d1cd4b639e3dce79132f36fedcd4eec8e"

      def install
        bin.install "klyro_v1.11.0_linux_amd64" => "klyro"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/klyro version")
  end
end
