require 'buildsystems/autotools'

class Eudev < Autotools
  description 'Gentoo standalone udev'
  homepage 'https://wiki.gentoo.org/wiki/Project:Eudev'
  version '3.3.2'
  license 'LGPL-2.1, MIT and GPL-2'
  compatibility 'all'
  source_url 'https://github.com/gentoo/eudev.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'a38c080b13385b1b1769c10caff17c1e311c2361950427f59393be802f45e84d',
     armv7l: 'a38c080b13385b1b1769c10caff17c1e311c2361950427f59393be802f45e84d',
       i686: 'iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiii',
     x86_64: 'bfb985aebfd7395773fc06b5cace4b8b743e497642a69005dd8c986652e153ac'
  })

  depends_on 'acl' => :library
  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'gperf' => :build
  depends_on 'libxslt' => :build
  depends_on 'util_linux' => :library

  def self.patch
    system 'sed -i s,/usr/bin/xsltproc,xsltproc,g man/make.sh'
  end

  autotools_configure_options '--enable-hwdb \
              --enable-rule-generator'
end
