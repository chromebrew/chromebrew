require 'buildsystems/autotools'

class Eudev < Autotools
  description 'Gentoo standalone udev'
  homepage 'https://wiki.gentoo.org/wiki/Project:Eudev'
  version '3.3.1'
  license 'LGPL-2.1, MIT and GPL-2'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/gentoo/eudev.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'f9d6d77434d19e605e4ab103c2aa3046fa76269e8efbbef87abe5e5ebe345483',
     armv7l: 'f9d6d77434d19e605e4ab103c2aa3046fa76269e8efbbef87abe5e5ebe345483',
     x86_64: '3e9afb2e39719b654e38e5540f4fd89edd4f3029fc76567ae35d182bf1eb9e0c'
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
