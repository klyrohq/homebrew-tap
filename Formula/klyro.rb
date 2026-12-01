class Klyro < Formula
  desc "Klyro command-line interface"
  homepage "https://klyro.security"
  version "1.11.5"

  on_macos do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.5/klyro_v1.11.5_darwin_arm64"
      sha256 "f986dea25b30c1e0208b1b37db4ab2377a8d434c824880e31a0fbc786347bd13"

      def install
        bin.install "klyro_v1.11.5_darwin_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.5/klyro_v1.11.5_darwin_amd64"
      sha256 "a1a0a319ffe3d937ac78414f038bff89a1cd51c1814373dfabddf1486defa50f"

      def install
        bin.install "klyro_v1.11.5_darwin_amd64" => "klyro"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://get.klyro.security/cli/v1.11.5/klyro_v1.11.5_linux_arm64"
      sha256 "c0fa8c55b3ab16e64708f092645d8d188625e328572aa71b614d8db051e633fa"

      def install
        bin.install "klyro_v1.11.5_linux_arm64" => "klyro"
      end
    end

    on_intel do
      url "https://get.klyro.security/cli/v1.11.5/klyro_v1.11.5_linux_amd64"
      sha256 "f9dfd2bf14b83dfeed986e7cb575f2fcbb3403835eff1618896484ff08d8d548"

      def install
        bin.install "klyro_v1.11.5_linux_amd64" => "klyro"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/klyro version")
  end
end
