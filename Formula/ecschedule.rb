class Ecschedule < Formula
  version '0.21.3'
  homepage 'https://github.com/Songmu/ecschedule'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/Songmu/ecschedule/releases/download/v0.21.3/ecschedule_v0.21.3_darwin_arm64.zip'
      sha256 '1011da192d723db972c25470f8412ecd8c2c0d569fa4c62398bcc361ffe57665'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/Songmu/ecschedule/releases/download/v0.21.3/ecschedule_v0.21.3_darwin_amd64.zip'
      sha256 '32c6abacd693f27b3244e5a4310d2479ae65ce7d26099e10c60220539f930058'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/Songmu/ecschedule/releases/download/v0.21.3/ecschedule_v0.21.3_linux_arm64.tar.gz'
      sha256 'b56cc15d95d3c8a2bb26f815987af681bf347ff1d88ff39293fccee19ee34ba4'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/Songmu/ecschedule/releases/download/v0.21.3/ecschedule_v0.21.3_linux_amd64.tar.gz'
      sha256 '6e50c1dae9b8d6ffe5487778c76012b93ab34394e61633a2321c33b0427fce10'
    end
  end

  head do
    url 'https://github.com/Songmu/ecschedule.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'ecschedule'
  end
end
