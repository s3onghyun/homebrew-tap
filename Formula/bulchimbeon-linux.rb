class BulchimbeonLinux < Formula
  desc "Keep the machine awake while AI coding agents work"
  homepage "https://github.com/s3onghyun/bulchimbeon"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/s3onghyun/bulchimbeon/releases/download/v0.12.8/bulchimbeon_0.12.8_linux_amd64.tar.gz"
      sha256 "914337ab66ebffe03a7355d353df75e4a63339622a63a6d5e08f29f6813da19f"
    end
    on_arm do
      url "https://github.com/s3onghyun/bulchimbeon/releases/download/v0.12.8/bulchimbeon_0.12.8_linux_arm64.tar.gz"
      sha256 "cb98422a8b8ca8a731536a61776404cd84d4e8e23e86b6a9a167051c79dd91be"
    end
  end

  def install
    bin.install "bulchimbeon"
  end

  service do
    run [opt_bin/"bulchimbeon", "run"]
    keep_alive crashed: true
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bulchimbeon version")
  end
end
