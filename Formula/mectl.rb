class Mectl < Formula
  desc "MiddlEarth command-line client"
  homepage "https://github.com/janfonas/mectl-releases"
  version "0.18.0"

  on_macos do
    on_arm do
      url "https://github.com/janfonas/mectl-releases/releases/download/v0.18.0/mectl_0.18.0_darwin_arm64.tar.gz"
      sha256 "3992133e874e8ed326d86606a796ec93d171069e06706d4c7bc40e684616a6c1"
    end
    on_intel do
      url "https://github.com/janfonas/mectl-releases/releases/download/v0.18.0/mectl_0.18.0_darwin_amd64.tar.gz"
      sha256 "1fcdaab3b55eb20896980ce58c36c8d3ad855b403ee8479da648f2490fd76e68"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/janfonas/mectl-releases/releases/download/v0.18.0/mectl_0.18.0_linux_amd64.tar.gz"
      sha256 "f6d8fbadec513c9b96ed46049de2bf7dd7164f8382f79739f8bb54cd1ba143a0"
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
