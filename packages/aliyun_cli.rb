require 'package'

class Aliyun_cli < Package
  description 'Alibaba Cloud CLI'
  homepage 'https://www.alibabacloud.com/help/en/cli/'
  version '3.7.0'
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'https://github.com/aliyun/aliyun-cli.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '432e00f49c45df1006f8a00cd83242b0dcfa0687d1406609ad0f70d97e467296',
     armv7l: '432e00f49c45df1006f8a00cd83242b0dcfa0687d1406609ad0f70d97e467296',
       i686: 'd0a451f795286b25dd67fe319d5c8f8d54be1250266020c55db2988068ac492b',
     x86_64: '4e781d101d512987148e74e4c6383302a87ec37454fddea45679f3ceaa343b1f'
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
