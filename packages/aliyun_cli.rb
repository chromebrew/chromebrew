require 'package'

class Aliyun_cli < Package
  description 'Alibaba Cloud CLI'
  homepage 'https://www.alibabacloud.com/help/en/cli/'
  version '3.6.2'
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'https://github.com/aliyun/aliyun-cli.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'cbc5e5cfaf4a6bd4eb01bb3eb487dc1bb77d21f5546d9fc6a20268e8f49d9726',
     armv7l: 'cbc5e5cfaf4a6bd4eb01bb3eb487dc1bb77d21f5546d9fc6a20268e8f49d9726',
       i686: 'f81adbb94e523d98acd07c4444c04c3758c578bab583ddce3f42309cd36a3279',
     x86_64: '9e2cd309f693b068fce21a18d5a012095b9c913ff249209e51e4f0a22f65cdad'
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
