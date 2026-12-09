class Klyro < Formula
  desc "Klyro command-line interface"
  homepage "https://klyro.security"
  version "1.11.10"

  on_macos do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.10/klyro_v1.11.10_darwin_arm64"
      sha256 "ccfe56a88e13753ddf572ac0cf2272494545fee36b162d9df3e0080a107ba500"

      def install
        bin.install "klyro_v1.11.10_darwin_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.10/klyro_v1.11.10_darwin_amd64"
      sha256 "07df418ce254ce98adae02525693ec019c86d8df6f0e0858fe1751e5c0851f8a"

      def install
        bin.install "klyro_v1.11.10_darwin_amd64" => "klyro"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.10/klyro_v1.11.10_linux_arm64"
      sha256 "d533ee9ca0d2b9e5423886c07cbcb4e1bea50c9f3493a6e35ea3ad6d1df28879"

      def install
        bin.install "klyro_v1.11.10_linux_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.10/klyro_v1.11.10_linux_amd64"
      sha256 "cb293961eb0fe501825133d04b43152e2cf2166bfd6b8bf22b65a6d35990432b"

      def install
        bin.install "klyro_v1.11.10_linux_amd64" => "klyro"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/klyro version")
  end
end
