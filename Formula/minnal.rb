class Minnal < Formula
  desc "AI coding agent powered by Claude and ChatGPT"
  homepage "https://github.com/codeslord/minnal"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/codeslord/minnal/releases/download/v0.13.0/minnal-macos-aarch64.tar.gz"
      sha256 "5c8a1a0ca055c5047c174de4c496eb799890960f1cb8b30beeb13c12addc6fe1"

      def install
        bin.install "minnal-macos-aarch64" => "minnal"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/codeslord/minnal/releases/download/v0.13.0/minnal-linux-x86_64.tar.gz"
      sha256 "77a7ec92c149cce096f9e041746db2a934a49a096caa9ec7b3223226a2e750e1"

      def install
        libexec.install "minnal-linux-x86_64", "minnal-linux-x86_64.bin"
        libexec.install Dir["libssl.so*"], Dir["libcrypto.so*"]
        (bin/"minnal").write <<~SH
          #!/bin/sh
          exec "#{libexec}/minnal-linux-x86_64" "$@"
        SH
      end
    end

    on_arm do
      url "https://github.com/codeslord/minnal/releases/download/v0.13.0/minnal-linux-aarch64.tar.gz"
      sha256 "08510a5159770e5d70c1ba2b2550bec9f77f1918f5ba5242c7892140e52131a7"

      def install
        bin.install "minnal-linux-aarch64" => "minnal"
      end
    end
  end

  test do
    assert_match "minnal", shell_output("#{bin}/minnal --version")
  end
end
