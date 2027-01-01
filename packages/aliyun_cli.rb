require 'package'

class Aliyun_cli < Package
  description 'Alibaba Cloud CLI'
  homepage 'https://www.alibabacloud.com/help/en/cli/'
  version '3.7.8'
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'https://github.com/aliyun/aliyun-cli.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '81d1cb13a2310b540ea00ac2009d801f45f0bc99509b0316324508cb4bb201be',
     armv7l: '81d1cb13a2310b540ea00ac2009d801f45f0bc99509b0316324508cb4bb201be',
       i686: '5824c03a426e7ccb1baa986735f93d4548ad96e509212f626a22dfb3dcc1fc1f',
     x86_64: 'f2eee9e6634d5da73b6678e6df51f341a553da0657fdd36472e385a410f25eba'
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
