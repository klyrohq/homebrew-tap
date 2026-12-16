class Klyro < Formula
  desc "Klyro command-line interface"
  homepage "https://klyro.security"
  version "1.12.1"

  on_macos do
    on_arm do
      url "https://get.klyro.security/cli/v1.12.1/klyro_v1.12.1_darwin_arm64"
      sha256 "26b5955bd268068e5edbe40b687bddae5506133ed874ee170bdbba929d58a1c2"

      def install
        bin.install "klyro_v1.12.1_darwin_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.12.1/klyro_v1.12.1_darwin_amd64"
      sha256 "e8658ee42f7c7c47d79f022f3054cb117c92aae0b038b5c275f6ad77302aac62"

      def install
        bin.install "klyro_v1.12.1_darwin_amd64" => "klyro"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://get.klyro.security/cli/v1.12.1/klyro_v1.12.1_linux_arm64"
      sha256 "d58e66ca06ce366e441ae1153656b0114a34f4ddce3895d6b2b6eb9d04a2d7f0"

      def install
        bin.install "klyro_v1.12.1_linux_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.12.1/klyro_v1.12.1_linux_amd64"
      sha256 "71be6c7dca79f3f26069d266c2e3961f3ca15293be2bc10d0671e806208bf3c7"

      def install
        bin.install "klyro_v1.12.1_linux_amd64" => "klyro"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/klyro version")
  end
end
