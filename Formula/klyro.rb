class Klyro < Formula
  desc "Klyro command-line interface"
  homepage "https://klyro.security"
  version "1.11.8"

  on_macos do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.8/klyro_v1.11.8_darwin_arm64"
      sha256 "6d546a34b07b4902320c2bae718d95ad7af786a2647439268d70f8d3155e9f0e"

      def install
        bin.install "klyro_v1.11.8_darwin_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.8/klyro_v1.11.8_darwin_amd64"
      sha256 "c5e4ad6764c11ace1c788d2b2b5e7e4e9841e05c67f5f310bc54be5dd2e83bed"

      def install
        bin.install "klyro_v1.11.8_darwin_amd64" => "klyro"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.8/klyro_v1.11.8_linux_arm64"
      sha256 "c62a5338d3e0fd2a582252e6503552cff087626d8218dafbd6704beeb6d158f7"

      def install
        bin.install "klyro_v1.11.8_linux_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.8/klyro_v1.11.8_linux_amd64"
      sha256 "bee2d16fa7380c797f979f82cb522350c25b1c27d7eaa9a47c646378f5209593"

      def install
        bin.install "klyro_v1.11.8_linux_amd64" => "klyro"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/klyro version")
  end
end
