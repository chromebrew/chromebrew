require 'package'

class Aliyun_cli < Package
  description 'Alibaba Cloud CLI'
  homepage 'https://www.alibabacloud.com/help/en/cli/'
  version '3.6.6'
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'https://github.com/aliyun/aliyun-cli.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '674fd0abf1bdbe6816fa108aafbc53ca51b3365364e20cc9d4cd779f887114e3',
     armv7l: '674fd0abf1bdbe6816fa108aafbc53ca51b3365364e20cc9d4cd779f887114e3',
       i686: 'd82c81bcf39dc2e0002abb2bbb10d3100550de9a62c209a466eec9099c1bdce5',
     x86_64: '9aa8705d7cee0f82c9efd51db5d6eb916e55724a2f006cfbc0bbf445eadf432a'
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
