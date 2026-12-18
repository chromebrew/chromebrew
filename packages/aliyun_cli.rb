require 'package'

class Aliyun_cli < Package
  description 'Alibaba Cloud CLI'
  homepage 'https://www.alibabacloud.com/help/en/cli/'
  version '3.6.7'
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'https://github.com/aliyun/aliyun-cli.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'faf8ceefac91d2ca94fc058d0eef3842929639b5bf0d6efb422b489ed3120882',
     armv7l: 'faf8ceefac91d2ca94fc058d0eef3842929639b5bf0d6efb422b489ed3120882',
       i686: 'e5c4aca5aa380ed7ca37b279f8a324e194109a43605507e418150280785de597',
     x86_64: '4278a39beb8da84a9c8e71586ad9cbb0eac6de15510cc397c8ce2eabb19ddf84'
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
