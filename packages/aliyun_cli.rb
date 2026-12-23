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
    aarch64: '254393e0c32cbd7ceb49a8fa2e9339fb14ac310b514691cfa9bcdc3bcd2182a3',
     armv7l: '254393e0c32cbd7ceb49a8fa2e9339fb14ac310b514691cfa9bcdc3bcd2182a3',
       i686: 'e2695eb2ac9778737d4736e5dff67784c7d020f076fe9ccdda8c16e3a45fcad1',
     x86_64: '169636141d1667296ecfcd2956bc49287512a6cde45b4c11a4554b4241759052'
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
