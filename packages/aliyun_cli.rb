require 'package'

class Aliyun_cli < Package
  description 'Alibaba Cloud CLI'
  homepage 'https://www.alibabacloud.com/help/en/cli/'
  version '3.6.5'
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'https://github.com/aliyun/aliyun-cli.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '8966c5d0730df939af1317647934b8af695f75732e82fbed46782f14c72ff150',
     armv7l: '8966c5d0730df939af1317647934b8af695f75732e82fbed46782f14c72ff150',
       i686: '5b3cdf79ed8ce7b9f88949a92e94f43ccc4b465784028cec43038829d77551d1',
     x86_64: '358597f39ef97de0c193dc1bbdf557ff62841306007d836f4e192bd2d3f0f204'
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
