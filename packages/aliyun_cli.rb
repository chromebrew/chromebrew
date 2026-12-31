require 'package'

class Aliyun_cli < Package
  description 'Alibaba Cloud CLI'
  homepage 'https://www.alibabacloud.com/help/en/cli/'
  version '3.7.7'
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'https://github.com/aliyun/aliyun-cli.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'f33ff4a9b6e4d5ae4b8c07906079ca9afeb73695065f31cd09db6ea903daa165',
     armv7l: 'f33ff4a9b6e4d5ae4b8c07906079ca9afeb73695065f31cd09db6ea903daa165',
       i686: '798fffe864c374362a392f0ab5d22d884d192b38151e0fa93c4db2c980dca00e',
     x86_64: 'd96c281a6dbbe923bfff8f2b736b572e56900af7bb531b339e4fdc875596e0b8'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'go' => :build

  def self.build
    system 'make'
  end

  def self.install
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/bin"
    FileUtils.install 'out/aliyun', "#{CREW_DEST_PREFIX}/bin", mode: 0o755
  end

  def self.postinstall
    ExitMessage.add "\nType 'aliyun --help' to get started.\n"
  end
end
