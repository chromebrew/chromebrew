require 'buildsystems/autotools'

class Flex < Autotools
  description 'Flex (The Fast Lexical Analyzer) is a fast lexical analyser generator tool for generating programs that perform pattern-matching on text.'
  homepage 'https://www.gnu.org/software/flex/'
  version '2.7.26'
  license 'BSD'
  compatibility 'all'
  source_url 'https://github.com/westes/flex.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'c946c01dee425b70abbe1336cd7235a9ef1afa9f89a455cba126117e91288a5a',
     armv7l: 'c946c01dee425b70abbe1336cd7235a9ef1afa9f89a455cba126117e91288a5a',
       i686: '909e3281d1af3ca7e02c3ef6e0fdcb6a29d6ccd3575cc8d5f59879828a39d508',
     x86_64: '8cc8b1a1e7a796823966b8fec9b82f243622481c836ad1ee8fe1e6abdb969cca'
  })

  depends_on 'bison' => :build
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'm4' => :build

  autotools_configure_options '--with-pic --disable-static --enable-shared'

  autotools_install_extras do
    FileUtils.ln_s "#{CREW_PREFIX}/bin/flex", "#{CREW_DEST_PREFIX}/bin/lex"
  end
end
