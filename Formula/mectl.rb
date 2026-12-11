class Mectl < Formula
  desc "MiddlEarth command-line client"
  homepage "https://github.com/janfonas/mectl-releases"
  version "0.18.1"

  on_macos do
    on_arm do
      url "https://github.com/janfonas/mectl-releases/releases/download/v0.18.1/mectl_0.18.1_darwin_arm64.tar.gz"
      sha256 "48857458aa76197e8c4d69b2006b80005e5206056567363eb5f4643aa4c681da"
    end
    on_intel do
      url "https://github.com/janfonas/mectl-releases/releases/download/v0.18.1/mectl_0.18.1_darwin_amd64.tar.gz"
      sha256 "50c7a087b2ca46946870777a44ef027d672769e69ab0acf1abfe4f8c27b1557e"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/janfonas/mectl-releases/releases/download/v0.18.1/mectl_0.18.1_linux_amd64.tar.gz"
      sha256 "1f24fa3bda927758cef3263ee9ef3f0d21c3423838c41cabcba668116536b7b0"
    end
  end

  def install
    supported = (OS.mac? && (Hardware::CPU.arm? || Hardware::CPU.intel?)) ||
                (OS.linux? && Hardware::CPU.intel?)
    odie "mectl supports macOS arm64/amd64 and Linux amd64 only" unless supported
    bin.install "mectl"
		doc.install "THIRD_PARTY_NOTICES.txt"
  end

  test do
    ENV["HOME"] = testpath.to_s
    ENV["XDG_CONFIG_HOME"] = (testpath/"config").to_s
    assert_equal "mectl version #{version}", shell_output("#{bin}/mectl version").lines.first.chomp
		assert_path_exists doc/"THIRD_PARTY_NOTICES.txt"
		refute_empty (doc/"THIRD_PARTY_NOTICES.txt").read
  end
end
