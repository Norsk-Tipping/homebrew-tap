class Mectl < Formula
  desc "MiddlEarth command-line client"
  homepage "https://github.com/janfonas/mectl-releases"
  version "0.17.2"

  on_macos do
    on_arm do
      url "https://github.com/janfonas/mectl-releases/releases/download/v0.17.2/mectl_0.17.2_darwin_arm64.tar.gz"
      sha256 "74558e3a6627a32d42d946ae7bd895ee2ffacde40d9122d650b57c66e3a2a49b"
    end
    on_intel do
      url "https://github.com/janfonas/mectl-releases/releases/download/v0.17.2/mectl_0.17.2_darwin_amd64.tar.gz"
      sha256 "7c9dca99e3b03d87226bbb00cb176cd4861cd12c5239a158d0dcce7e6c953a6e"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/janfonas/mectl-releases/releases/download/v0.17.2/mectl_0.17.2_linux_amd64.tar.gz"
      sha256 "bf330eb5c2c97e4d45fac7f83c2cc879c5cebaeed68100d2f7ee6f19a7fe8d28"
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
