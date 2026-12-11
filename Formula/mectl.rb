class Mectl < Formula
  desc "MiddlEarth command-line client"
  homepage "https://github.com/janfonas/mectl-releases"
  version "0.18.2"

  on_macos do
    on_arm do
      url "https://github.com/janfonas/mectl-releases/releases/download/v0.18.2/mectl_0.18.2_darwin_arm64.tar.gz"
      sha256 "885793043ffd979e8d05153e8c9ece02e61de8df8a8d18a497a2e8ab870af45d"
    end
    on_intel do
      url "https://github.com/janfonas/mectl-releases/releases/download/v0.18.2/mectl_0.18.2_darwin_amd64.tar.gz"
      sha256 "f8430af949d3a6fa721186f1731cfd4dd9daa004443f708f2d8fa912b0ff26ac"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/janfonas/mectl-releases/releases/download/v0.18.2/mectl_0.18.2_linux_amd64.tar.gz"
      sha256 "98d12bed95bb41f5bacc3399ff2fa47dc58eb089771e06e8b033ee44d3f12108"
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
