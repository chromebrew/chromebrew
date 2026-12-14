require 'buildsystems/autotools'

class Gifsicle < Autotools
  description 'Gifsicle is a command-line tool for creating, editing, and getting information about GIF images and animations.'
  homepage 'http://www.lcdf.org/gifsicle/'
  version '1.100'
  license 'GPL-2 and MIT'
  compatibility 'all'
  source_url 'https://github.com/kohler/gifsicle.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '31a8911d3ae4dd00640ff3320bd779f5c1c7b901792de24a1432eb0b896443c7',
     armv7l: '31a8911d3ae4dd00640ff3320bd779f5c1c7b901792de24a1432eb0b896443c7',
       i686: '47939dcd0d8a94c064f96fbaef88a7e2a37b77602147ceac16e5a6cedff2b166',
     x86_64: '2686cd0096ddc3070e9406fd77b6f34dd7df58f353c6a8fa2217ca56bb34129f'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable

  autotools_configure_options '--without-x --disable-gifview'

  def self.patch
    system "sed -i 's,/usr/bin/perl,#{CREW_PREFIX}/bin/perl,' test/testie"
  end

  def self.prebuild
    system './bootstrap.sh'
  end

  run_tests
end
