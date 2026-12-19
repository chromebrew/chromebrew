require 'package'

class Aliyun_cli < Package
  description 'Alibaba Cloud CLI'
  homepage 'https://www.alibabacloud.com/help/en/cli/'
  version '3.6.8'
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'https://github.com/aliyun/aliyun-cli.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '04d54d940a3ed6d59b69bd1c7743420d3e123cc7b490ef225ae2e90df0bb49bc',
     armv7l: '04d54d940a3ed6d59b69bd1c7743420d3e123cc7b490ef225ae2e90df0bb49bc',
       i686: '4c6140b55f48cbc0d4cc47e852bd55f396206fb7120066a86e925d9a56b04133',
     x86_64: 'd085de84dd0b4ab21153ea2f79b643c0fcb1c2a56d2cef8476268f8fc75d71bc'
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
