class Mectl < Formula
  desc "MiddlEarth command-line client"
  homepage "https://github.com/janfonas/mectl-releases"
  version "0.19.0"

  on_macos do
    on_arm do
      url "https://github.com/janfonas/mectl-releases/releases/download/v0.19.0/mectl_0.19.0_darwin_arm64.tar.gz"
      sha256 "ac94ebd85143799b5cb99c20a0454027f3296fdf85feece71139e8c261ffe109"
    end
    on_intel do
      url "https://github.com/janfonas/mectl-releases/releases/download/v0.19.0/mectl_0.19.0_darwin_amd64.tar.gz"
      sha256 "6bc7f5f6a33a7ad1ea83c7542c17b4d2021c689d81ba21ad77ef517026d8500c"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/janfonas/mectl-releases/releases/download/v0.19.0/mectl_0.19.0_linux_amd64.tar.gz"
      sha256 "78fc0d0f5d4e162ec241508a49e37090679a59720fc95d2db268aec15237a158"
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
