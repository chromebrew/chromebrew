require 'package'

class Aliyun_cli < Package
  description 'Alibaba Cloud CLI'
  homepage 'https://www.alibabacloud.com/help/en/cli/'
  version '3.7.7'
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'https://github.com/aliyun/aliyun-cli.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '79941b2817b0e982098e24329a2029fdaf8d391177d92f8d1fe3d79f68323a5b',
     armv7l: '79941b2817b0e982098e24329a2029fdaf8d391177d92f8d1fe3d79f68323a5b',
       i686: 'c4a32023ba32cb3a4c76ece40eaea4d26ca9b9be3a7230d34c590473042378a5',
     x86_64: '5d0fd7b363da575f07121136c61a435b665a63d0b7c81475f740ee95cc825420'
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
