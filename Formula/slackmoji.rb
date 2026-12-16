class Slackmoji < Formula
  desc "Manage custom Slack emoji through your signed-in Chrome session"
  homepage "https://github.com/peterldowns/slackmoji"
  version "0.1.0"

  on_macos do
    # darwin-arm64
    if Hardware::CPU.arm?
      url "https://github.com/peterldowns/slackmoji/releases/download/0.1.0+commit.aef83c9/slackmoji-darwin-arm64"
      sha256 "dd5ef45a968dd0b6b026d7bc29f8346a170136f7088dd6a8557c357520f04753" # darwin-arm64
      def install
        bin.install "slackmoji-darwin-arm64" => "slackmoji"
      end
    end
    # darwin-amd64
    if Hardware::CPU.intel?
      url "https://github.com/peterldowns/slackmoji/releases/download/0.1.0+commit.aef83c9/slackmoji-darwin-amd64"
      sha256 "f5aaa5321ad62ffac29a7e36388631e20857123ddf2b64f078dbc81796099a8a" # darwin-amd64
      def install
        bin.install "slackmoji-darwin-amd64" => "slackmoji"
      end
    end
  end

  on_linux do
    # linux-arm64
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/peterldowns/slackmoji/releases/download/0.1.0+commit.aef83c9/slackmoji-linux-arm64"
      sha256 "3a77cc626dc59fdaf4617df8acf90701618866e26490fdf27f52c562a4e37b7e" # linux-arm64
      def install
        bin.install "slackmoji-linux-arm64" => "slackmoji"
      end
    end
    # linux-amd64
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/peterldowns/slackmoji/releases/download/0.1.0+commit.aef83c9/slackmoji-linux-amd64"
      sha256 "900525167dcb95d58cc9ee5e6774a009e7b2e416436e00f74ff1e6bfba468157" # linux-amd64
      def install
        bin.install "slackmoji-linux-amd64" => "slackmoji"
      end
    end
  end

  test do
    system "#{bin}/slackmoji", "--help"
  end
end
