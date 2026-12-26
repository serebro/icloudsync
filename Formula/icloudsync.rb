class Icloudsync < Formula
  desc "Mirror iCloud Drive, Photos and Shared Albums to an external disk"
  homepage "https://github.com/serebro/icloudsync"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/serebro/icloudsync/releases/download/v0.1.1/icloudsync_v0.1.1_darwin_arm64.tar.gz"
      sha256 "eb13d5b335f36fe36fe686c380fccbeb4349ae43c885a482734df3cb6a5e9268"
    else
      url "https://github.com/serebro/icloudsync/releases/download/v0.1.1/icloudsync_v0.1.1_darwin_amd64.tar.gz"
      sha256 "6765251db9e4055175d1b4fa642580242399fe1d694954bc25afc969ef3aa7d6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/serebro/icloudsync/releases/download/v0.1.1/icloudsync_v0.1.1_linux_arm64.tar.gz"
      sha256 "0ac9d9a1147b953ef4618fd51a0efcecb745e3a220410e17751bbb00f406a0b0"
    else
      url "https://github.com/serebro/icloudsync/releases/download/v0.1.1/icloudsync_v0.1.1_linux_amd64.tar.gz"
      sha256 "e239fdf92f6a607dc9bb8f5d7f4e8dc331187c6629c6823370a48c754b6933ab"
    end
  end

  def install
    bin.install "icloudsync"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/icloudsync version")
  end
end
