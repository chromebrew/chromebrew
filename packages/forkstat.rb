require 'package'

class Forkstat < Package
  description 'Forkstat is a program that logs process fork(), exec() and exit() activity.'
  homepage 'https://github.com/ColinIanKing/forkstat'
  version '0.04.01'
  license 'GPL-2'
  compatibility 'all'
  source_url 'https://github.com/ColinIanKing/forkstat.git'
  git_hashtag "V#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'f3020f8c5dd89c32f71e94e27f6bfc382cd04ddc8145701456e66f86c03fea9e',
     armv7l: 'f3020f8c5dd89c32f71e94e27f6bfc382cd04ddc8145701456e66f86c03fea9e',
       i686: '1ecb3c070ae872d8dad0a911acc63828d97b29a9e85d072633971e497e2983d8',
     x86_64: '75b1d98ccd12e9c1f790ca34c1521915afd2d76a5c5953ce9c4da433eb163123'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable

  def self.build
    system 'make'
  end

  def self.install
    system 'make', "PREFIX=#{CREW_PREFIX}", "DESTDIR=#{CREW_DEST_DIR}", 'install'
  end
end
