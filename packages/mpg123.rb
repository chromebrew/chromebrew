require 'buildsystems/autotools'

class Mpg123 < Autotools
  description 'Fast console MPEG Audio Player and decoder library.'
  homepage 'http://www.mpg123.org/'
  version '1.34.1'
  license 'GPL-2 and LGPL-2.1'
  compatibility 'all'
  source_url "https://sourceforge.net/projects/mpg123/files/mpg123/#{version}/mpg123-#{version}.tar.bz2"
  source_sha256 'e96ff1978a60511fa2e23c06bcd056d81f57e2a11de7d3dcbbaca71975fcb0ad'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '2c155de9b9c6cd4b3b95fd7e43728ee903522747e47f3ea1aaac4fc29d7ebdf4',
     armv7l: '2c155de9b9c6cd4b3b95fd7e43728ee903522747e47f3ea1aaac4fc29d7ebdf4',
       i686: '0bbb82bbe4b6dd69aba1251047174060ad8e8118296966c6169873869ace9780',
     x86_64: '38dbb628919d5b7d3040d646261ecb73089d6e69822708695be8d35d73be38a5'
  })

  depends_on 'alsa_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library

  autotools_configure_options "--with-audio=alsa #{'--with-cpu=i386' if ARCH.eql?('i686')}"
end
