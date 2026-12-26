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
    aarch64: '8a603b121ce681f4e42ccaa61c3b80d147e56a212fb8e4c3f111c9d64cd88db9',
     armv7l: '8a603b121ce681f4e42ccaa61c3b80d147e56a212fb8e4c3f111c9d64cd88db9',
       i686: '83e27d87f0620c6ad0b4b9735a7d1facab4a169fe9a34d8ab211fdeb448b93ea',
     x86_64: 'dd3d14a936ecbd8a93d01bf7f31326c1f7fb7139a4dbb4e1ef249fb34c4f5bb0'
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
