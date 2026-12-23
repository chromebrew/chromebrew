require 'package'

class Aliyun_cli < Package
  description 'Alibaba Cloud CLI'
  homepage 'https://www.alibabacloud.com/help/en/cli/'
  version '3.7.2'
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'https://github.com/aliyun/aliyun-cli.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '0eadbc01798cb00452fce36eb14b2f65b6cb2639963288b55b2020813f4f9fbb',
     armv7l: '0eadbc01798cb00452fce36eb14b2f65b6cb2639963288b55b2020813f4f9fbb',
       i686: '52bc2d96be651176f6e32d7578698ed7b55c341e44a9d80d12894643c8ec65b3',
     x86_64: 'b7af272a47ba5e29cb74fe9a6925a43941234310a271ba4865bdb40185d33bd0'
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
