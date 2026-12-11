require 'buildsystems/autotools'

class Flex < Autotools
  description 'Flex (The Fast Lexical Analyzer) is a fast lexical analyser generator tool for generating programs that perform pattern-matching on text.'
  homepage 'https://www.gnu.org/software/flex/'
  version '2.7.19'
  license 'BSD'
  compatibility 'all'
  source_url 'https://github.com/westes/flex.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '83642a8fb19dbe2bbb0e8f9583b6751b054d0141cb63e478e5b60416c71d7ac2',
     armv7l: '83642a8fb19dbe2bbb0e8f9583b6751b054d0141cb63e478e5b60416c71d7ac2',
       i686: '1619dc924709a93b8609818acfc229b9e84aae374ff11e0b81a44cc75183d6a1',
     x86_64: '74c892142909296d3dbe464a7a1fa32483739e54545584395f7fd6d60bf2d85f'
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
