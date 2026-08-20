class Slackmoji < Formula
  desc "Manage custom Slack emoji through your signed-in Chrome session"
  homepage "https://github.com/peterldowns/slackmoji"
  version "0.1.0"

  on_macos do
    # darwin-arm64
    if Hardware::CPU.arm?
      url "https://github.com/peterldowns/slackmoji/releases/download/0.1.0+commit.00bd463/slackmoji-darwin-arm64"
      sha256 "954a3ad637cdfe1d7f3d801a997a26b8ed2620b1ed09e381ce643189d60dacdc" # darwin-arm64
      def install
        bin.install "slackmoji-darwin-arm64" => "slackmoji"
      end
    end
    # darwin-amd64
    if Hardware::CPU.intel?
      url "https://github.com/peterldowns/slackmoji/releases/download/0.1.0+commit.00bd463/slackmoji-darwin-amd64"
      sha256 "545d7ee2776d44d995a1e28f33e1dd87160c6bd9b835d22d28669279f822ba36" # darwin-amd64
      def install
        bin.install "slackmoji-darwin-amd64" => "slackmoji"
      end
    end
  end

  on_linux do
    # linux-arm64
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/peterldowns/slackmoji/releases/download/0.1.0+commit.00bd463/slackmoji-linux-arm64"
      sha256 "f06a3d547400a1e171be192b6e167552ec2be54c4b4427df18d9cf69798a8441" # linux-arm64
      def install
        bin.install "slackmoji-linux-arm64" => "slackmoji"
      end
    end
    # linux-amd64
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/peterldowns/slackmoji/releases/download/0.1.0+commit.00bd463/slackmoji-linux-amd64"
      sha256 "c95a5fe42e391ed8c216972dd2cf502f3c1cfd5c1ea19042b7461ba7fc11246d" # linux-amd64
      def install
        bin.install "slackmoji-linux-amd64" => "slackmoji"
      end
    end
  end

  test do
    system "#{bin}/slackmoji", "--help"
  end
end
