class Slackmoji < Formula
  desc "Manage custom Slack emoji through your signed-in Chrome session"
  homepage "https://github.com/peterldowns/slackmoji"
  version "0.1.0"

  on_macos do
    # darwin-arm64
    if Hardware::CPU.arm?
      url "https://github.com/peterldowns/slackmoji/releases/download/0.1.0+commit.eaacd9f/slackmoji-darwin-arm64"
      sha256 "3bf51847e79c8a552384740522549ac2659da4236c32203da063c1efedfe6615" # darwin-arm64
      def install
        bin.install "slackmoji-darwin-arm64" => "slackmoji"
      end
    end
    # darwin-amd64
    if Hardware::CPU.intel?
      url "https://github.com/peterldowns/slackmoji/releases/download/0.1.0+commit.eaacd9f/slackmoji-darwin-amd64"
      sha256 "5ef4e4910f3160366e49403fe451956934376f9ad01db188e9e8c1c5ccecd7ef" # darwin-amd64
      def install
        bin.install "slackmoji-darwin-amd64" => "slackmoji"
      end
    end
  end

  on_linux do
    # linux-arm64
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/peterldowns/slackmoji/releases/download/0.1.0+commit.eaacd9f/slackmoji-linux-arm64"
      sha256 "5e2e3318542df106f72d7b4d8bf9143c9a59fb221b08ff290d3071c0f9e506d2" # linux-arm64
      def install
        bin.install "slackmoji-linux-arm64" => "slackmoji"
      end
    end
    # linux-amd64
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/peterldowns/slackmoji/releases/download/0.1.0+commit.eaacd9f/slackmoji-linux-amd64"
      sha256 "2656e238f0aed3ed76edd7d8897b1d0e36959199471358eaded2c9629a756854" # linux-amd64
      def install
        bin.install "slackmoji-linux-amd64" => "slackmoji"
      end
    end
  end

  test do
    system "#{bin}/slackmoji", "--help"
  end
end
