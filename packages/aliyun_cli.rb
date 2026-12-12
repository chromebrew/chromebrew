require 'package'

class Aliyun_cli < Package
  description 'Alibaba Cloud CLI'
  homepage 'https://www.alibabacloud.com/help/en/cli/'
  version '3.6.3'
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'https://github.com/aliyun/aliyun-cli.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '8c6ce64eeea58ebbb60984375d36a7b58e5bb524243ed64cce63079d4d73cb39',
     armv7l: '8c6ce64eeea58ebbb60984375d36a7b58e5bb524243ed64cce63079d4d73cb39',
       i686: '6486175784beed86edb863fa1f3feff517b0157c9c079624033f4e24d5a0966a',
     x86_64: 'e612fc1057a09a00bb3273737f5fa92caac2d726a7c5b443a1aa38569a3b42f0'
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
