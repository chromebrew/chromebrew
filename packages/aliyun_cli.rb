require 'package'

class Aliyun_cli < Package
  description 'Alibaba Cloud CLI'
  homepage 'https://www.alibabacloud.com/help/en/cli/'
  version '3.7.5'
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'https://github.com/aliyun/aliyun-cli.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'b74ece8205ac91cc9256dad443a10881c1688226fee7413c8be0e9014ec2843d',
     armv7l: 'b74ece8205ac91cc9256dad443a10881c1688226fee7413c8be0e9014ec2843d',
       i686: '4b27045f95a4b2daa841359186972ec1460a2df17628334df1d4df1b2a500409',
     x86_64: 'b84a335a80c994c14d3d5f8682ddc08e5adf0e6e16e9219ebcf1139ed4f38769'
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
