class Klyro < Formula
  desc "Klyro command-line interface"
  homepage "https://klyro.security"
  version "1.11.6"

  on_macos do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.6/klyro_v1.11.6_darwin_arm64"
      sha256 "69eb91966566393f6251b22bfe1b4d1a3047680e064bc7cfb86be7d23b3619c8"

      def install
        bin.install "klyro_v1.11.6_darwin_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.6/klyro_v1.11.6_darwin_amd64"
      sha256 "ed7e7fc11aff8f6727680cf264c8afbddee6bd1939e1d50006b56bf8b172ce60"

      def install
        bin.install "klyro_v1.11.6_darwin_amd64" => "klyro"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.6/klyro_v1.11.6_linux_arm64"
      sha256 "e5be0f5b24b87a8aef08883ac3ce3d51c3dab00648555f81e1bdd6f320c69d6c"

      def install
        bin.install "klyro_v1.11.6_linux_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.6/klyro_v1.11.6_linux_amd64"
      sha256 "78d1e9e945db4b928ba115abba015b2018a39acbb18067f5db03cc719c991eee"

      def install
        bin.install "klyro_v1.11.6_linux_amd64" => "klyro"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/klyro version")
  end
end
