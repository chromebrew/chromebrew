require 'package'

class Aliyun_cli < Package
  description 'Alibaba Cloud CLI'
  homepage 'https://www.alibabacloud.com/help/en/cli/'
  version '3.6.0'
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'https://github.com/aliyun/aliyun-cli.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'c4b34df5e65e2b94e101e270077e8f712ce33f76eb2c70b57cd894367543506f',
     armv7l: 'c4b34df5e65e2b94e101e270077e8f712ce33f76eb2c70b57cd894367543506f',
       i686: '3a1b0aa185d9fbf9fdd6ebb43ef151b9c1c478ffc204fefc7919a83bcc68a813',
     x86_64: '6dd338521e11383ef41a9d1fe56437bed54c83e6dc80fa3f8c82c7010cf94e55'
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
