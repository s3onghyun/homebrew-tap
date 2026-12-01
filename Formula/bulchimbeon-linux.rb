class BulchimbeonLinux < Formula
  desc "Keep the machine awake while AI coding agents work"
  homepage "https://github.com/s3onghyun/bulchimbeon"
  license "MIT"

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/s3onghyun/bulchimbeon/releases/download/v0.12.7/bulchimbeon_0.12.7_linux_amd64.tar.gz"
      sha256 "2ad1e4cc988feea4980652cd52b11652c0af0eb1bbc39777fdb50e839cc71889"
    end
    on_arm do
      url "https://github.com/s3onghyun/bulchimbeon/releases/download/v0.12.7/bulchimbeon_0.12.7_linux_arm64.tar.gz"
      sha256 "1c4d885f186a7f1aebb1d7f7c2724d49a75fd80aa028d09fcde95d66fc150d16"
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
