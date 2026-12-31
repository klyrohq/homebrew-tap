class Klyro < Formula
  desc "Klyro command-line interface"
  homepage "https://klyro.security"
  version "1.12.2"

  on_macos do
    on_arm do
      url "https://get.klyro.security/cli/v1.12.2/klyro_v1.12.2_darwin_arm64"
      sha256 "d8b7f0da113f06f4bf9f726a9078f256744503da8a1546c27668c224356b6b3e"

      def install
        bin.install "klyro_v1.12.2_darwin_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.12.2/klyro_v1.12.2_darwin_amd64"
      sha256 "955d19c5ce0bf4f347a793155bbd8c3324bed4e92ed7fa517cccbf2d806c7f32"

      def install
        bin.install "klyro_v1.12.2_darwin_amd64" => "klyro"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://get.klyro.security/cli/v1.12.2/klyro_v1.12.2_linux_arm64"
      sha256 "b27bc2c8c4c33f6af17c5296064cbd697e828a9ea81f3b099ce4c28dd7113c48"

      def install
        bin.install "klyro_v1.12.2_linux_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.12.2/klyro_v1.12.2_linux_amd64"
      sha256 "40e49d9f6487b6897752206457da87f03426c5a2d0d51a5147338f40461821c1"

      def install
        bin.install "klyro_v1.12.2_linux_amd64" => "klyro"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/klyro version")
  end
end
