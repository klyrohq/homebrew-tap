class Klyro < Formula
  desc "Klyro command-line interface"
  homepage "https://klyro.security"
  version "1.11.9"

  on_macos do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.9/klyro_v1.11.9_darwin_arm64"
      sha256 "82debd49c1b8b0e9cea1450c3d2937369466dffda7ccd893221700a6f10a3ecf"

      def install
        bin.install "klyro_v1.11.9_darwin_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.9/klyro_v1.11.9_darwin_amd64"
      sha256 "c73191672e3e7d4c5da18ae9e6dfa3f4bf5d9bc860a5894b5bbd3835535961f5"

      def install
        bin.install "klyro_v1.11.9_darwin_amd64" => "klyro"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.9/klyro_v1.11.9_linux_arm64"
      sha256 "e283f092c7f7da5b68e4a1cd7c5b1c1ff8b949ec1c5b8ad3839596d62c96ff11"

      def install
        bin.install "klyro_v1.11.9_linux_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.9/klyro_v1.11.9_linux_amd64"
      sha256 "fa3f4ef0ce033bdc64bc342c9766e523512fb3c50d7c172bd304adc86cc1c72b"

      def install
        bin.install "klyro_v1.11.9_linux_amd64" => "klyro"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/klyro version")
  end
end
