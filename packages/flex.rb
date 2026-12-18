require 'buildsystems/autotools'

class Flex < Autotools
  description 'Flex (The Fast Lexical Analyzer) is a fast lexical analyser generator tool for generating programs that perform pattern-matching on text.'
  homepage 'https://www.gnu.org/software/flex/'
  version '2.7.23'
  license 'BSD'
  compatibility 'all'
  source_url 'https://github.com/westes/flex.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '8e3a4b508ef6401e783922d913117f2407815faa27f23ed461d64862e5039d5d',
     armv7l: '8e3a4b508ef6401e783922d913117f2407815faa27f23ed461d64862e5039d5d',
       i686: 'd070f8a8a7759e3dfaa3563f2b93193b4bffc517bed57b6c426c4584851a1c28',
     x86_64: 'e83a37aa9025a8bda2f43d9fbe439aa2a9515adf8979f6e8d0fbb99f4df51e9f'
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
